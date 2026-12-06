import type { RecurrenceDraft } from './recurrence';
import type { ReminderKind } from '../../supabase/functions/_shared/reminder-due.ts';
import type { EventAudience, EventEditTarget } from '../types';
import { addLocalDays, localParts, zonedDateTimeToInstant } from '../../supabase/functions/_shared/time-zone.ts';
import { toDateInputValue } from './date.ts';

export type EventDraft = {
  title: string;
  description: string;
  audience: EventAudience;
  startsAt: string;
  endsAt: string;
  allDay: boolean;
  reminderKind: ReminderKind | null;
  recurrence: RecurrenceDraft;
};

// Keep an all-day occurrence's length when moving its start to another local date.
// The mutation boundary remains authoritative for scope, lineage and collisions.
export function moveRecurringAllDayDraftStart(target: EventEditTarget | null, draft: EventDraft, value: string): EventDraft {
  const next = { ...draft, startsAt: value };
  const rule = target?.event.recurrence_rule;
  if (target?.kind !== 'occurrence' || !draft.allDay || rule?.frequency !== 'weekly'
    || rule.interval !== 2 || rule.days_of_week.length !== 1 || target.event.recurrence_until !== null
    || !draft.startsAt || !value || !draft.endsAt) return next;
  const dates = [draft.startsAt, value, draft.endsAt].map(s => new Date(s));
  if (dates.some(d => !Number.isFinite(d.getTime()))) return next;
  const [before, after, end] = dates.map(d => localParts(d, rule.time_zone));
  const day = (d: typeof before) => Date.UTC(d.year, d.month - 1, d.day) / 86400000;
  const delta = day(after) - day(before);
  if (delta) next.endsAt = toDateInputValue(zonedDateTimeToInstant({ ...end, ...addLocalDays(end, delta) }, rule.time_zone));
  return next;
}

export function draftFromEditTarget(target: EventEditTarget, draft: EventDraft, toDateInputValue: (date: Date) => string): EventDraft {
  if (target.kind === 'event') {
    return draft;
  }

  return {
    ...draft,
    title: target.occurrence.title,
    description: target.occurrence.description ?? '',
    startsAt: toDateInputValue(new Date(target.occurrence.occurrence_starts_at)),
    endsAt: target.occurrence.occurrence_ends_at ? toDateInputValue(new Date(target.occurrence.occurrence_ends_at)) : '',
    allDay: target.occurrence.all_day,
  };
}
