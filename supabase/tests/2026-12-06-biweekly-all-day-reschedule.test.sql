begin;
select no_plan();
insert into auth.users(id,email) values ('a0000000-0000-4000-8000-000000000001','reschedule-owner@example.invalid'),('a0000000-0000-4000-8000-000000000002','reschedule-outsider@example.invalid');
insert into public.spaces(id,name,kind,invite_code,created_by) values ('a0000000-0000-4000-8000-000000000011','Reschedule','personal','RSLOCAL','a0000000-0000-4000-8000-000000000001');
insert into public.space_members(space_id,user_id,role) values ('a0000000-0000-4000-8000-000000000011','a0000000-0000-4000-8000-000000000001','owner');
select set_config('request.jwt.claim.sub','a0000000-0000-4000-8000-000000000001',true);
create function pg_temp.seed(label text, all_day_value boolean default true, rule jsonb default '{"version":1,"frequency":"weekly","interval":2,"days_of_week":[1],"time_zone":"Asia/Shanghai"}') returns uuid language plpgsql as $$
declare result uuid;
begin insert into public.events(space_id,created_by,scope,owner_user_id,title,starts_at,ends_at,all_day,recurrence_rule,time_zone,reminder_kind)
 values('a0000000-0000-4000-8000-000000000011','a0000000-0000-4000-8000-000000000001','personal','a0000000-0000-4000-8000-000000000001',label,'2026-11-09 00:00+08','2026-11-10 00:00+08',all_day_value,rule,'Asia/Shanghai',null) returning id into result;return result;end;$$;
create function pg_temp.move(e uuid, new_day date default '2026-11-30', old_day date default '2026-11-23') returns public.events language sql as $$
 select public.save_event_edit(e,(select updated_at from public.events where id=e),'personal','a0000000-0000-4000-8000-000000000001',jsonb_build_object('title','moved','description','selected content','starts_at',(new_day::timestamp at time zone 'Asia/Shanghai'),'ends_at',((new_day+1)::timestamp at time zone 'Asia/Shanghai')),'this-and-future',old_day);
$$;
select pg_temp.seed('main') as main \gset
select public.upsert_occurrence_override(:'main','2026-11-09','{"title":"history","starts_at":"2026-11-10T00:00:00+08:00","ends_at":null}');
select public.upsert_occurrence_override(:'main','2026-11-23','{"title":"selected exception"}');
select public.delete_occurrence(:'main','2026-12-07');
select public.upsert_occurrence_override(:'main','2026-12-21','{"title":"custom","description":"retain","starts_at":"2026-12-22T00:00:00+08:00","ends_at":null}');
set local role authenticated;
select lives_ok(format('select pg_temp.move(%L)',:'main'),'user example cross-date split succeeds');
select id as child from public.events where parent_event_id=:'main' \gset
select is((select starts_at from public.events where id=:'child'),'2026-11-30 00:00+08'::timestamptz,'new anchor starts this week');
select is((select ends_at from public.events where id=:'child'),'2026-12-01 00:00+08'::timestamptz,'calendar duration retained');
select is((select recurrence_until from public.events where id=:'main'),'2026-11-23 00:00+08'::timestamptz,'history cut at original scheduled instant');
select ok((select all_day and recurrence_rule->>'interval'='2' and recurrence_rule->'days_of_week'='[1]'::jsonb and series_id=:'main' and recurrence_until is null from public.events where id=:'child'),'all-day, interval, weekday, lineage, unbounded end preserved');
select is((select count(*) from public.event_occurrence_exceptions where event_id=:'main' and occurrence_date='2026-11-09' and override_data->>'title'='history'),1::bigint,'historical exception unchanged');
select is((select count(*) from public.event_occurrence_exceptions where event_id=:'main' and occurrence_date>='2026-11-23'),0::bigint,'future exceptions atomically leave old segment');
select is((select count(*) from public.event_occurrence_exceptions where event_id=:'child' and occurrence_date='2026-12-14' and exception_type='deleted'),1::bigint,'cancellation follows matching instance');
select is((select (override_data->>'starts_at')::timestamptz from public.event_occurrence_exceptions where event_id=:'child' and occurrence_date='2026-12-28'),'2026-12-29 00:00+08'::timestamptz,'custom date preserves relative offset');
select ok((select override_data->>'title'='custom' and override_data->>'description'='retain' and override_data->'ends_at'='null'::jsonb from public.event_occurrence_exceptions where event_id=:'child' and occurrence_date='2026-12-28'),'custom content and explicit null preserved');
select is((select count(*) from public.event_occurrence_exceptions where event_id=:'child' and occurrence_date='2026-11-30'),0::bigint,'selected override absorbed into edited baseline');
reset role;
select pg_temp.seed('weekday') as e \gset
select lives_ok(format('select pg_temp.move(%L,''2026-12-01'')',:'e'),'target weekday may change');
select is((select recurrence_rule->'days_of_week' from public.events where parent_event_id=:'e'),'[2]'::jsonb,'new single weekday derived on server');
select pg_temp.seed('earlier-safe') as e \gset
select lives_ok(format('select pg_temp.move(%L,''2026-11-16'')',:'e'),'move earlier within safe gap allowed');
select pg_temp.seed('collision') as e \gset
select throws_ok(format('select pg_temp.move(%L,''2026-11-09'')',:'e'),'22023',null,'cannot move into retained history');
select is((select recurrence_until from public.events where id=:'e'),null::timestamptz,'rejection preserves history boundary');
select pg_temp.seed('finite') as e \gset
update public.events set recurrence_until='2027-01-01' where id=:'e';
select throws_ok(format('select pg_temp.move(%L)',:'e'),'22023',null,'finite series cross-date rejected');
select pg_temp.seed('timed',false) as e \gset
select throws_ok(format('select pg_temp.move(%L)',:'e'),'22023',null,'timed series cross-date rejected');
select pg_temp.seed('weekly',true,'{"version":1,"frequency":"weekly","interval":1,"days_of_week":[1],"time_zone":"Asia/Shanghai"}') as e \gset
select throws_ok(format('select pg_temp.move(%L)',:'e'),'22023',null,'non-biweekly cross-date rejected');
select pg_temp.seed('multi',true,'{"version":1,"frequency":"weekly","interval":2,"days_of_week":[1,3],"time_zone":"Asia/Shanghai"}') as e \gset
select throws_ok(format('select pg_temp.move(%L)',:'e'),'22023',null,'multiple weekdays cross-date rejected');
select pg_temp.seed('deleted') as e \gset
select public.delete_occurrence(:'e','2026-11-23');
select throws_ok(format('select pg_temp.move(%L)',:'e'),'P0001','Cannot split a deleted occurrence','deleted target cannot be split');
select pg_temp.seed('bad-key') as e \gset
insert into public.event_occurrence_exceptions(event_id,occurrence_date,exception_type,override_data) values(:'e','2026-12-08','deleted',null);
select throws_ok(format('select pg_temp.move(%L)',:'e'),'22023',null,'unmappable exception rejected');
select is((select count(*) from public.events where parent_event_id=:'e'),0::bigint,'exception failure rolls child insertion back');
select is((select recurrence_until from public.events where id=:'e'),null::timestamptz,'exception failure rolls cutoff back');
select is((select count(*) from public.event_occurrence_exceptions where event_id=:'e'),1::bigint,'exception failure preserves original row');
select pg_temp.seed('history-display') as e \gset
select public.upsert_occurrence_override(:'e','2026-11-09','{"starts_at":"2026-11-30T00:00:00+08:00","ends_at":null}');
select throws_ok(format('select pg_temp.move(%L)',:'e'),'22023',null,'new series must not hit moved history display');
select pg_temp.seed('moved-collision') as e \gset
select public.upsert_occurrence_override(:'e','2026-12-07','{"starts_at":"2026-12-21T00:00:00+08:00","ends_at":null}');
select throws_ok(format('select pg_temp.move(%L)',:'e'),'22023',null,'migrated override cannot collide with another scheduled instance');
select pg_temp.seed('same-day',false) as e \gset
select lives_ok(format('select pg_temp.move(%L,''2026-11-23'')',:'e'),'old same-day timed split remains supported');
select pg_temp.seed('history-vs-moved') as e \gset
select public.upsert_occurrence_override(:'e','2026-11-09','{"starts_at":"2026-12-08T00:00:00+08:00","ends_at":null}');
select public.upsert_occurrence_override(:'e','2026-12-07','{"starts_at":"2026-12-01T00:00:00+08:00","ends_at":null}');
select throws_ok(format('select pg_temp.move(%L)',:'e'),'22023',null,'migrated and historical custom intervals cannot overlap');
select pg_temp.seed('history-on-child-end') as e \gset
select public.upsert_occurrence_override(:'e','2026-11-09','{"starts_at":"2026-12-01T00:00:00+08:00","ends_at":null}');
select throws_ok(format('select pg_temp.move(%L)',:'e'),'22023',null,'history on child multi-day end date is protected');
select pg_temp.seed('missing-fields') as e \gset
select public.upsert_occurrence_override(:'e','2026-12-07','{"title":"title only"}');
select lives_ok(format('select pg_temp.move(%L)',:'e'),'omitted times remain inherited');
select ok((select not (x.override_data ? 'starts_at') and not (x.override_data ? 'ends_at') and x.override_data->>'title'='title only' from public.event_occurrence_exceptions x join public.events e on e.id=x.event_id where e.parent_event_id=:'e'),'missing fields not materialized');
select pg_temp.seed('null-end') as e \gset
select lives_ok(format($q$select public.save_event_edit(%L,(select updated_at from public.events where id=%L),'personal','a0000000-0000-4000-8000-000000000001','{"title":"no end","starts_at":"2026-11-30T00:00:00+08:00","ends_at":null}','this-and-future','2026-11-23')$q$,:'e',:'e'),'null child end preserved');
select is((select ends_at from public.events where parent_event_id=:'e'),null::timestamptz,'null ends_at remains null');
select pg_temp.seed('child-segment') as e \gset
select pg_temp.move(:'e','2026-11-23');
select throws_ok(format('select pg_temp.move(%L,''2026-11-16'',''2026-11-09'')',:'e'),'22023',null,'existing future segment rejected');
select pg_temp.seed('stale') as e \gset
select throws_ok(format($q$select public.save_event_edit(%L,'2000-01-01','personal','a0000000-0000-4000-8000-000000000001','{"starts_at":"2026-11-30T00:00:00+08:00"}','this-and-future','2026-11-23')$q$,:'e'),'40001','Event was modified concurrently','stale write rejected');
select set_config('request.jwt.claim.sub','a0000000-0000-4000-8000-000000000002',true);
select throws_ok(format('select pg_temp.move(%L)',:'e'),'42501',null,'outsider cannot reschedule');

select set_config('request.jwt.claim.sub','a0000000-0000-4000-8000-000000000001',true);
select pg_temp.seed('dst-history') as e \gset
update public.events set starts_at='2026-10-31 23:00-04',ends_at='2026-11-01 23:00-05',time_zone='America/New_York',recurrence_rule='{"version":1,"frequency":"weekly","interval":2,"days_of_week":[6],"time_zone":"America/New_York"}' where id=:'e';
select throws_ok(format($q$select public.save_event_edit(%L,(select updated_at from public.events where id=%L),'personal','a0000000-0000-4000-8000-000000000001','{"title":"DST","starts_at":"2026-11-16T00:00:00-05:00","ends_at":null}','this-and-future','2026-11-28')$q$,:'e',:'e'),'22023',null,'DST absolute history duration cannot overlap new anchor');
select is((select recurrence_until from public.events where id=:'e'),null::timestamptz,'DST collision rolls cutoff back');
select pg_temp.seed('dst-map') as e \gset
update public.events set starts_at='2026-10-05 00:00-04',ends_at=null,time_zone='America/New_York',reminder_kind='all_day_same_day_08',recurrence_rule='{"version":1,"frequency":"weekly","interval":2,"days_of_week":[1],"time_zone":"America/New_York"}' where id=:'e';
select reminder_schedule_changed_at as old_marker from public.events where id=:'e' \gset
select public.upsert_occurrence_override(:'e','2026-11-02','{"title":"DST custom","starts_at":"2026-11-02T09:15:00-05:00","ends_at":"2026-11-02T10:15:00-05:00"}');
-- Session timezone intentionally differs from the event's rule timezone.
set local time zone 'Pacific/Auckland';
select lives_ok(format($q$select public.save_event_edit(%L,(select updated_at from public.events where id=%L),'personal','a0000000-0000-4000-8000-000000000001','{"title":"DST moved","starts_at":"2026-10-12T00:00:00-04:00","ends_at":null}','this-and-future','2026-10-19')$q$,:'e',:'e'),'DST mapping succeeds independently of session timezone');
select is((select (x.override_data->>'starts_at')::timestamptz from public.event_occurrence_exceptions x join public.events c on c.id=x.event_id where c.parent_event_id=:'e' and x.occurrence_date='2026-10-26'),'2026-10-26 09:15-04'::timestamptz,'mapped exception retains local clock across DST');
select is((select (x.override_data->>'ends_at')::timestamptz from public.event_occurrence_exceptions x join public.events c on c.id=x.event_id where c.parent_event_id=:'e'),'2026-10-26 10:15-04'::timestamptz,'mapped end retains local clock across DST');
select ok((select all_day and time_zone='America/New_York' and reminder_kind='all_day_same_day_08' and reminder_schedule_changed_at>:'old_marker'::timestamptz from public.events where parent_event_id=:'e'),'reminder configuration inherited and new schedule marker refreshed');
set local time zone 'UTC';
select pg_temp.seed('long-span') as e \gset
select throws_ok(format($q$select public.save_event_edit(%L,(select updated_at from public.events where id=%L),'personal','a0000000-0000-4000-8000-000000000001','{"title":"long","starts_at":"2026-11-30T00:00:00+08:00","ends_at":"2026-12-13T00:00:00+08:00"}','this-and-future','2026-11-23')$q$,:'e',:'e'),'22023',null,'unsafe long child span rejected');
select pg_temp.seed('long-override') as e \gset
select public.upsert_occurrence_override(:'e','2026-12-07','{"starts_at":"2026-12-07T00:00:00+08:00","ends_at":"2026-12-20T00:00:00+08:00"}');
select throws_ok(format('select pg_temp.move(%L)',:'e'),'22023',null,'unsafe long override span rejected');
select is((select count(*) from public.events where parent_event_id=:'e'),0::bigint,'long override rejection rolls child back');
select * from finish();
rollback;
