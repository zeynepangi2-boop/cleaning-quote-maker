-- Visitors may add rows. Nobody can read them with the public key.
create table public.usage_events (
  id bigint generated always as identity primary key,
  kind text not null check (kind in ('copy','save','print')),
  created_at timestamptz not null default now()
);
create table public.leads (
  id bigint generated always as identity primary key,
  email text not null check (length(email) <= 254 and email ~* '^[^@[:space:]]+@[^@[:space:]]+[.][^@[:space:]]+$'),
  created_at timestamptz not null default now()
);
alter table public.usage_events enable row level security;
alter table public.leads enable row level security;
revoke all on public.usage_events, public.leads from anon, authenticated;
grant insert (kind) on public.usage_events to anon;
grant insert (email) on public.leads to anon;
create policy "visitors add usage" on public.usage_events for insert to anon with check (true);
create policy "visitors add email" on public.leads for insert to anon with check (true);
