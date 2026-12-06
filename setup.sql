-- AM Studio: shared dashboard table
-- Supabase > SQL Editor > New query > paste all of this > Run

create table if not exists public.dashboard (
  id text primary key,
  data jsonb not null default '{}'::jsonb,
  rev integer not null default 0,
  updated_at timestamptz not null default now()
);

alter table public.dashboard enable row level security;

drop policy if exists "team read" on public.dashboard;
drop policy if exists "team insert" on public.dashboard;
drop policy if exists "team update" on public.dashboard;

create policy "team read"   on public.dashboard for select to authenticated using (true);
create policy "team insert" on public.dashboard for insert to authenticated with check (true);
create policy "team update" on public.dashboard for update to authenticated using (true) with check (true);
