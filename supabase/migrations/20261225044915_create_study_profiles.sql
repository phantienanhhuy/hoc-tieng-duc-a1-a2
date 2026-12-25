create table if not exists public.study_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default '',
  avatar text not null default '🇩🇪',
  color text not null default '#3B82F6',
  goal text not null default 'A1 & A2',
  a2_state jsonb,
  a1_state jsonb,
  updated_at timestamptz not null default now()
);

alter table public.study_profiles enable row level security;

revoke all on table public.study_profiles from public, anon, authenticated;
grant select, insert, update, delete on table public.study_profiles to authenticated;

drop policy if exists "Users read own profile" on public.study_profiles;
create policy "Users read own profile" on public.study_profiles
  for select to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Users insert own profile" on public.study_profiles;
create policy "Users insert own profile" on public.study_profiles
  for insert to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users update own profile" on public.study_profiles;
create policy "Users update own profile" on public.study_profiles
  for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users delete own profile" on public.study_profiles;
create policy "Users delete own profile" on public.study_profiles
  for delete to authenticated
  using ((select auth.uid()) = user_id);
