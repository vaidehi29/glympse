-- Run this in Supabase SQL Editor.
create table if not exists public.journey_sessions (
  session_id text primary key,
  status text not null default 'stopped' check (status in ('moving','paused','stopped')),
  elapsed integer not null default 0 check (elapsed between 0 and 4440),
  updated_at timestamptz not null default now()
);

alter table public.journey_sessions enable row level security;

-- Demo policy: anyone with the project anon key can read and write session rows.
-- Use only for a private test/demo project. For production, add authentication,
-- controller authorization, and a high-entropy unguessable session token.
create policy "demo read journey sessions"
on public.journey_sessions for select to anon using (true);

create policy "demo insert journey sessions"
on public.journey_sessions for insert to anon with check (true);

create policy "demo update journey sessions"
on public.journey_sessions for update to anon using (true) with check (true);

-- Enable Realtime for the table in Database > Publications if it is not already enabled.
