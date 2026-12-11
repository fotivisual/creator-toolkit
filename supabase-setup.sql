-- Creator Toolkit cloud sync (Supabase)
-- Run this once in Supabase Dashboard > SQL Editor.
create table if not exists public.creator_toolkit_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  contents jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.creator_toolkit_data enable row level security;

drop policy if exists "Users can read their own creator toolkit data" on public.creator_toolkit_data;
create policy "Users can read their own creator toolkit data"
on public.creator_toolkit_data for select
to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can insert their own creator toolkit data" on public.creator_toolkit_data;
create policy "Users can insert their own creator toolkit data"
on public.creator_toolkit_data for insert
to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update their own creator toolkit data" on public.creator_toolkit_data;
create policy "Users can update their own creator toolkit data"
on public.creator_toolkit_data for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

