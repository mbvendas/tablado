-- Rode uma vez no Supabase: SQL Editor > New query > Run
create table public.tablado (
  user_id uuid primary key references auth.users (id) on delete cascade,
  dados jsonb not null,
  atualizado timestamptz not null default now()
);
alter table public.tablado enable row level security;
-- cada pessoa só lê e grava a própria linha
create policy "somente o dono" on public.tablado for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
revoke all on public.tablado from anon;
grant select, insert, update on public.tablado to authenticated;
