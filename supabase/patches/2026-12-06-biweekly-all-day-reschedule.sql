-- Narrow cross-date reschedule; preserves existing table layout, ACL and same-day split behavior.
begin;

create or replace function public.split_recurring_event(
  p_source_event_id uuid,
  p_split_occurrence_date date,
  p_new_title text,
  p_new_description text,
  p_new_starts_at timestamptz,
  p_new_ends_at timestamptz,
  p_new_all_day boolean,
  p_new_recurrence_rule jsonb,
  p_expected_updated_at timestamptz default null
)
returns public.events
language plpgsql
security definer
set search_path = public
as $$
declare
  source_event public.events;
  split_instant timestamptz;
  source_time_zone text;
  child_event public.events;
  new_rule jsonb;
  new_date date;
  delta_days integer;
  old_anchor date;
  prior_end date;
  ex record;
  moved_data jsonb;
  moved_key date;
  field_name text;
  shifted timestamptz;
  shifted_local timestamp;
  child_span_days integer;
  candidate date;
  candidate_keys date[];
  candidate_start timestamptz;
  candidate_end date;
  cross_date boolean;
begin
  source_event := public.assert_manage_recurring_event(p_source_event_id, p_expected_updated_at);
  split_instant := public.recurring_occurrence_instant(source_event, p_split_occurrence_date);
  if split_instant is null then
    raise exception 'Occurrence date is not scheduled by the source event' using errcode = 'P0001';
  end if;
  if p_new_recurrence_rule is distinct from source_event.recurrence_rule then
    raise exception 'Split child must keep the source recurrence rule' using errcode = 'P0001';
  end if;
  if p_new_all_day is distinct from source_event.all_day then
    raise exception 'Split child must keep the source all-day value' using errcode = 'P0001';
  end if;
  source_time_zone := source_event.recurrence_rule ->> 'time_zone';
  new_date := (p_new_starts_at at time zone source_time_zone)::date;
  cross_date := new_date is distinct from p_split_occurrence_date;
  new_rule := source_event.recurrence_rule;
  if cross_date then
    if p_new_starts_at is null or not isfinite(p_new_starts_at)
      or (p_new_ends_at is not null and not isfinite(p_new_ends_at))
      or source_event.all_day is distinct from true
      or new_rule->>'frequency'<>'weekly' or (new_rule->>'interval')::integer<>2
      or jsonb_array_length(new_rule->'days_of_week')<>1 then
      raise exception '跨日改期仅支持单一星期几、每两周一次的全天重复事件。' using errcode='22023';
    end if;
    if source_event.recurrence_until is not null or exists (
      select 1 from public.events e where e.id<>source_event.id
        and coalesce(e.series_id,e.id)=coalesce(source_event.series_id,source_event.id)
        and (e.parent_event_id=source_event.id or e.starts_at>=split_instant)) then
      raise exception '已有截止日期或后续独立分段，不能整体跨日改期。' using errcode='22023';
    end if;
    old_anchor := (source_event.starts_at at time zone source_time_zone)::date;
    if extract(isodow from old_anchor)::integer<>(new_rule->'days_of_week'->>0)::integer then
      raise exception '原系列起点与星期规则不一致，无法安全改期。' using errcode='22023';
    end if;
    delta_days := new_date-p_split_occurrence_date;
    child_span_days := coalesce((p_new_ends_at at time zone source_time_zone)::date-new_date,0);
    if child_span_days>=13 or (p_new_ends_at is not null and extract(epoch from (p_new_ends_at-p_new_starts_at))>=13*86400) then
      raise exception '事件持续日期覆盖重复间隔，无法安全改期。' using errcode='22023';
    end if;
    if p_split_occurrence_date-14>=old_anchor then
      prior_end := p_split_occurrence_date-14;
      if source_event.ends_at is not null then
        prior_end := (((public.recurring_occurrence_instant(source_event,prior_end) at time zone 'UTC')
          +(source_event.ends_at-source_event.starts_at)) at time zone 'UTC' at time zone source_time_zone)::date;
      end if;
      if new_date<=prior_end then
        raise exception '新日期不能与保留的历史重叠或移到历史之前。' using errcode='22023';
      end if;
    end if;
    if exists (select 1 from public.events e where e.id<>source_event.id
      and coalesce(e.series_id,e.id)=coalesce(source_event.series_id,source_event.id)
      and (e.recurrence_until is null or new_date<(((e.recurrence_until at time zone 'UTC')+coalesce(e.ends_at-e.starts_at,interval '0')) at time zone 'UTC' at time zone source_time_zone)::date)) then
      raise exception '新日期进入既有历史分段，不能安全改期。' using errcode='22023';
    end if;
    new_rule := jsonb_set(new_rule,'{days_of_week}',jsonb_build_array(extract(isodow from new_date)::integer));
  end if;
  if p_new_title is null or btrim(p_new_title) = '' or (p_new_ends_at is not null and p_new_ends_at < p_new_starts_at) then
    raise exception 'Split child event data is invalid' using errcode = 'P0001';
  end if;

  perform 1 from public.event_occurrence_exceptions
  where event_id = source_event.id and occurrence_date >= p_split_occurrence_date
  for update;
  if exists (
    select 1 from public.event_occurrence_exceptions
    where event_id = source_event.id
      and occurrence_date = p_split_occurrence_date
      and exception_type = 'deleted'
  ) then
    raise exception 'Cannot split a deleted occurrence' using errcode = 'P0001';
  end if;

  update public.events
  set recurrence_until = split_instant,
      updated_at = clock_timestamp()
  where id = source_event.id;

  insert into public.events (
    space_id, created_by, scope, owner_user_id, title, description, starts_at, ends_at, all_day,
    recurrence_rule, reminder_kind, time_zone, series_id, parent_event_id, recurrence_until
  )
  values (
    source_event.space_id, source_event.created_by, source_event.scope, source_event.owner_user_id,
    p_new_title, p_new_description, p_new_starts_at, p_new_ends_at, source_event.all_day,
    new_rule, source_event.reminder_kind, source_event.time_zone, coalesce(source_event.series_id, source_event.id), source_event.id, source_event.recurrence_until
  )
  returning * into child_event;

  if not cross_date then
    insert into public.event_occurrence_exceptions (event_id, occurrence_date, exception_type, override_data)
    select child_event.id, occurrence_date, exception_type, override_data
    from public.event_occurrence_exceptions
    where event_id = source_event.id and occurrence_date > p_split_occurrence_date;
  else
    for ex in select * from public.event_occurrence_exceptions
      where event_id=source_event.id and occurrence_date>p_split_occurrence_date order by occurrence_date
    loop
      moved_key := ex.occurrence_date+delta_days;
      if public.recurring_occurrence_instant(source_event,ex.occurrence_date) is null
        or public.recurring_occurrence_instant(child_event,moved_key) is null then
        raise exception '未来例外不能一一映射到新日期，改期已取消。' using errcode='22023';
      end if;
      moved_data := ex.override_data;
      if ex.exception_type='override' then
        if jsonb_typeof(moved_data) is distinct from 'object' or moved_data='{}'::jsonb
          or exists(select 1 from jsonb_object_keys(moved_data) k where k not in ('title','description','starts_at','ends_at')) then
          raise exception '未来单次调整内容无法安全迁移。' using errcode='22023';
        end if;
        foreach field_name in array array['starts_at','ends_at'] loop
          if moved_data ? field_name and moved_data->field_name<>'null'::jsonb then
            if jsonb_typeof(moved_data->field_name)<>'string' then
              raise exception '未来单次调整时间无法安全迁移。' using errcode='22023';
            end if;
            begin
              shifted_local := ((moved_data->>field_name)::timestamptz at time zone source_time_zone)+make_interval(days=>delta_days);
              shifted := shifted_local at time zone source_time_zone;
              if not isfinite(shifted) or shifted at time zone source_time_zone<>shifted_local then raise exception 'non-finite'; end if;
            exception when others then
              raise exception '未来单次调整时间无法安全迁移。' using errcode='22023';
            end;
            moved_data := jsonb_set(moved_data,array[field_name],to_jsonb(shifted));
          elsif moved_data ? field_name and field_name='starts_at' then
            raise exception '未来单次调整开始时间为空，无法安全迁移。' using errcode='22023';
          end if;
        end loop;
        perform public.upsert_occurrence_override(child_event.id,moved_key,moved_data,null);
      elsif ex.exception_type='deleted' and moved_data is null then
        insert into public.event_occurrence_exceptions(event_id,occurrence_date,exception_type,override_data)
        values(child_event.id,moved_key,'deleted',null);
      else
        raise exception '未来例外类型无法安全迁移。' using errcode='22023';
      end if;
    end loop;
    -- Every retained historical override keeps its actual display interval. A
    -- migrated override also must not collide with another new scheduled slot.
    for ex in
      select x.event_id,x.occurrence_date,
        (v.actual_start at time zone source_time_zone)::date as actual_start,
        ((case when x.override_data ? 'ends_at' then coalesce((x.override_data->>'ends_at')::timestamptz,v.actual_start)
          else ((v.actual_start at time zone 'UTC')+coalesce(e.ends_at-e.starts_at,interval '0')) at time zone 'UTC' end) at time zone source_time_zone)::date as actual_end
      from public.event_occurrence_exceptions x join public.events e on e.id=x.event_id
      cross join lateral (select coalesce((x.override_data->>'starts_at')::timestamptz,public.recurring_occurrence_instant(e,x.occurrence_date)) as actual_start) v
      where coalesce(e.series_id,e.id)=coalesce(source_event.series_id,source_event.id)
        and x.exception_type='override'
        and (e.id=child_event.id or (e.id=source_event.id and x.occurrence_date<p_split_occurrence_date)
          or e.id not in (source_event.id,child_event.id))
    loop
      if ex.actual_start is null or ex.actual_end<ex.actual_start then
        raise exception '例外时间无法安全核对，改期已取消。' using errcode='22023';
      end if;
      if ex.event_id=child_event.id and ex.actual_start<new_date then
        raise exception '迁移后的单次调整早于新系列起点，无法安全改期。' using errcode='22023';
      end if;
      if ex.actual_end-ex.actual_start>=13 then
        raise exception '单次调整跨度过长，无法安全核对改期后的重叠。' using errcode='22023';
      end if;
      candidate := new_date+greatest(0,(ex.actual_start-new_date)/14)*14;
      candidate_keys := array[candidate,candidate+14];
      foreach candidate in array candidate_keys loop
        -- Cancelled/overridden slots are handled by their own actual intervals.
        if not exists(select 1 from public.event_occurrence_exceptions x
          where x.event_id=child_event.id and x.occurrence_date=candidate) then
          candidate_start := public.recurring_occurrence_instant(child_event,candidate);
          candidate_end := (((candidate_start at time zone 'UTC')+coalesce(child_event.ends_at-child_event.starts_at,interval '0'))
            at time zone 'UTC' at time zone source_time_zone)::date;
          if candidate<=ex.actual_end and candidate_end>=ex.actual_start then
            raise exception '新日期与历史或单次调整重叠，改期已取消。' using errcode='22023';
          end if;
        end if;
      end loop;
    end loop;
    if exists (
      with intervals as (
        select x.id,x.event_id,daterange((v.actual_start at time zone source_time_zone)::date,
          ((case when x.override_data ? 'ends_at' then coalesce((x.override_data->>'ends_at')::timestamptz,v.actual_start)
            else ((v.actual_start at time zone 'UTC')+coalesce(e.ends_at-e.starts_at,interval '0')) at time zone 'UTC' end) at time zone source_time_zone)::date,'[]') as span
        from public.event_occurrence_exceptions x join public.events e on e.id=x.event_id
        cross join lateral (select coalesce((x.override_data->>'starts_at')::timestamptz,public.recurring_occurrence_instant(e,x.occurrence_date)) as actual_start) v
        where coalesce(e.series_id,e.id)=coalesce(source_event.series_id,source_event.id) and x.exception_type='override'
          and (e.id=child_event.id or (e.id=source_event.id and x.occurrence_date<p_split_occurrence_date)
            or e.id not in (source_event.id,child_event.id))
      )
      select 1 from intervals a join intervals b on a.id<b.id and a.span && b.span
        where a.event_id=child_event.id or b.event_id=child_event.id) then
      raise exception '迁移后的单次调整互相重叠，改期已取消。' using errcode='22023';
    end if;
  end if;

  delete from public.event_occurrence_exceptions
  where event_id = source_event.id and occurrence_date >= p_split_occurrence_date;
  select * into child_event from public.events where id=child_event.id;
  return child_event;
end;
$$;

commit;
