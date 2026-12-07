-- Pega esto en Supabase → SQL Editor → Run
create table if not exists public.horas_state(
  id text primary key, data jsonb not null, updated_at timestamptz default now());
alter table public.horas_state enable row level security;
drop policy if exists "solo andres" on public.horas_state;
create policy "solo andres" on public.horas_state for all
  using ((auth.jwt()->>'email') = 'arecamaless@gmail.com')
  with check ((auth.jwt()->>'email') = 'arecamaless@gmail.com');
