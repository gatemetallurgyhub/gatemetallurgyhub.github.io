-- Gate Metallurgy Hub: answers and worked solutions, readable only by signed-in students.
-- Run once in Supabase: SQL Editor > New query > paste > Run.
--
-- BEFORE YOU RUN IT: replace your-email@example.com (one place, near the end) with the email
-- you use to sign in to the site. That account must already exist and be confirmed.
-- That account becomes the site owner, the only one allowed to upload or change solutions.

create table if not exists public.solutions (
  year       integer primary key check (year between 1980 and 2100),
  data       jsonb not null,
  updated_at timestamptz not null default now()
);

create table if not exists public.site_owner (
  user_id uuid primary key references auth.users (id) on delete cascade
);
alter table public.site_owner enable row level security;
revoke all on public.site_owner from anon, authenticated;

-- true only for the site owner (runs with the table owner's rights, so students never see site_owner)
create or replace function public.is_site_owner() returns boolean
language sql stable security definer set search_path = '' as $$
  select exists (select 1 from public.site_owner where user_id = (select auth.uid()));
$$;
revoke all on function public.is_site_owner() from public;
grant execute on function public.is_site_owner() to authenticated;

-- how many years of solutions are stored (a number only, so the site can check the upload)
create or replace function public.solutions_ready() returns integer
language sql stable security definer set search_path = '' as $$
  select count(*)::integer from public.solutions;
$$;
revoke all on function public.solutions_ready() from public;
grant execute on function public.solutions_ready() to anon, authenticated;

-- Row-level security: signed-in students can read; only the owner can add, change or delete.
alter table public.solutions enable row level security;
drop policy if exists "signed-in students can read" on public.solutions;
drop policy if exists "owner can add"    on public.solutions;
drop policy if exists "owner can change" on public.solutions;
drop policy if exists "owner can delete" on public.solutions;
create policy "signed-in students can read" on public.solutions
  for select to authenticated using (true);
create policy "owner can add" on public.solutions
  for insert to authenticated with check ((select public.is_site_owner()));
create policy "owner can change" on public.solutions
  for update to authenticated using ((select public.is_site_owner())) with check ((select public.is_site_owner()));
create policy "owner can delete" on public.solutions
  for delete to authenticated using ((select public.is_site_owner()));

-- Visitors who are not signed in get nothing.
revoke all on public.solutions from anon, authenticated;
grant select, insert, update, delete on public.solutions to authenticated;

-- Set the site owner. Replace the email here.
insert into public.site_owner (user_id)
select id from auth.users
where lower(email) = lower('your-email@example.com') and email_confirmed_at is not null
on conflict do nothing;

-- This should show owner_accounts = 1. If it shows 0, the email above has no confirmed account yet:
-- sign up on the site with it, confirm the email, and run this file again.
select count(*) as owner_accounts from public.site_owner;
