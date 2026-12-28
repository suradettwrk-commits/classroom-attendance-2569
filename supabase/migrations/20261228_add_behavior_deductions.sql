-- Separate behavior/point-deduction records. Does not touch scores, assignments or attendance.
-- Rollback: drop table public.behavior_deductions;
create table if not exists public.behavior_deductions (
  deduction_id text not null,
  term_id text not null,
  student_id text not null,
  subject_code text not null,
  deduct_date date not null,
  reason_code text,
  reason_text text not null,
  points numeric not null check (points >= 0),
  note text,
  recorder text,
  status text not null default 'Active',
  legacy_data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  primary key (term_id, deduction_id)
);
create index if not exists idx_behavior_deductions_term_subject_date
  on public.behavior_deductions (term_id, subject_code, deduct_date);
create index if not exists idx_behavior_deductions_term_student
  on public.behavior_deductions (term_id, student_id);

grant select, insert, update, delete on table public.behavior_deductions to authenticated;
alter table public.behavior_deductions enable row level security;
drop policy if exists staff_select_behavior_deductions on public.behavior_deductions;
drop policy if exists staff_insert_behavior_deductions on public.behavior_deductions;
drop policy if exists staff_update_behavior_deductions on public.behavior_deductions;
drop policy if exists staff_delete_behavior_deductions on public.behavior_deductions;
create policy staff_select_behavior_deductions on public.behavior_deductions for select to authenticated using (public.is_active_staff());
create policy staff_insert_behavior_deductions on public.behavior_deductions for insert to authenticated with check (public.is_active_staff());
create policy staff_update_behavior_deductions on public.behavior_deductions for update to authenticated using (public.is_active_staff()) with check (public.is_active_staff());
create policy staff_delete_behavior_deductions on public.behavior_deductions for delete to authenticated using (public.is_active_staff());
