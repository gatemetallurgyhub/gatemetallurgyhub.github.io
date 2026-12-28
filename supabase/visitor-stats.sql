-- Visitor counts for Gate Metallurgy Hub.
-- Run once in Supabase: SQL Editor > New query > paste > Run.
-- The site can add a row for each page visit, but nobody can read these rows
-- through the site or the public key. Only you see them, in your Supabase dashboard.

create table if not exists public.page_views (
  id        bigint generated always as identity primary key,
  at        timestamptz not null default now(),
  page      text not null check (char_length(page) <= 60),
  visitor   text check (char_length(visitor) <= 40),   -- random id kept in the visitor's browser
  device    text check (device in ('phone', 'tablet', 'desktop')),
  user_id   uuid default auth.uid()                    -- filled only for signed-in students
);

alter table public.page_views enable row level security;

drop policy if exists "anyone can add a page view" on public.page_views;
create policy "anyone can add a page view" on public.page_views
  for insert to anon, authenticated
  with check (user_id is null or user_id = (select auth.uid()));

revoke all on public.page_views from anon, authenticated;
grant insert on public.page_views to anon, authenticated;

create index if not exists page_views_at on public.page_views (at);
