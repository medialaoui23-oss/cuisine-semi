-- Cuisine du semi : à coller une seule fois dans Supabase > SQL Editor > Run
create table if not exists public.kv (
  k text primary key,
  v jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.kv enable row level security;
grant select, insert, update, delete on public.kv to authenticated;
drop policy if exists "famille" on public.kv;
create policy "famille" on public.kv for all to authenticated
  using ((auth.jwt() ->> 'email') = 'famille@example.com')
  with check ((auth.jwt() ->> 'email') = 'famille@example.com');
alter publication supabase_realtime add table public.kv;
