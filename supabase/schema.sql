-- Pesquisa de garantia estendida — banco no Supabase.
-- Rode tudo no SQL Editor do projeto (uma vez). No fim, cadastre os e-mails em "membros".

-- quem pode usar: pesquisador lança e vê visitas; admin também edita a capa do relatório
create table if not exists public.membros (
  email text primary key check (email = lower(email)),
  papel text not null default 'pesquisador' check (papel in ('pesquisador', 'admin'))
);

-- uma linha por visita; o conteúdo (loja, itens, checklist, fotos…) fica em "doc"
create table if not exists public.visitas (
  id text primary key,
  doc jsonb not null,
  atualizado_por text,
  atualizado_em timestamptz not null default now()
);

-- capa do relatório (id = 'main')
create table if not exists public.config (
  id text primary key,
  doc jsonb not null
);

create or replace function public.eh_membro() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from membros where email = lower(auth.jwt() ->> 'email'))
$$;

create or replace function public.eh_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from membros where email = lower(auth.jwt() ->> 'email') and papel = 'admin')
$$;

-- registra quem salvou e quando
create or replace function public.carimbo_visita() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  new.atualizado_por := lower(auth.jwt() ->> 'email');
  new.atualizado_em := now();
  return new;
end $$;
drop trigger if exists carimbo_visita on public.visitas;
create trigger carimbo_visita before insert or update on public.visitas
  for each row execute function public.carimbo_visita();

alter table public.membros enable row level security;
alter table public.visitas enable row level security;
alter table public.config  enable row level security;

drop policy if exists "ver o proprio papel" on public.membros;
create policy "ver o proprio papel" on public.membros for select to authenticated
  using (email = lower(auth.jwt() ->> 'email'));

drop policy if exists "membros leem visitas" on public.visitas;
drop policy if exists "membros criam visitas" on public.visitas;
drop policy if exists "membros alteram visitas" on public.visitas;
drop policy if exists "membros excluem visitas" on public.visitas;
create policy "membros leem visitas"    on public.visitas for select to authenticated using (public.eh_membro());
create policy "membros criam visitas"   on public.visitas for insert to authenticated with check (public.eh_membro());
create policy "membros alteram visitas" on public.visitas for update to authenticated using (public.eh_membro()) with check (public.eh_membro());
create policy "membros excluem visitas" on public.visitas for delete to authenticated using (public.eh_membro());

drop policy if exists "membros leem a capa" on public.config;
drop policy if exists "admin cria a capa" on public.config;
drop policy if exists "admin altera a capa" on public.config;
create policy "membros leem a capa" on public.config for select to authenticated using (public.eh_membro());
create policy "admin cria a capa"   on public.config for insert to authenticated with check (public.eh_admin());
create policy "admin altera a capa" on public.config for update to authenticated using (public.eh_admin()) with check (public.eh_admin());

-- fotos: bucket público (o link de cada foto tem um nome aleatório); só membros enviam e apagam
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('fotos', 'fotos', true, 10485760, array['image/jpeg', 'image/png', 'image/webp'])
on conflict (id) do nothing;

drop policy if exists "membros enviam fotos" on storage.objects;
drop policy if exists "membros apagam fotos" on storage.objects;
create policy "membros enviam fotos" on storage.objects for insert to authenticated
  with check (bucket_id = 'fotos' and public.eh_membro());
create policy "membros apagam fotos" on storage.objects for delete to authenticated
  using (bucket_id = 'fotos' and public.eh_membro());

-- a lista de visitas atualiza sozinha quando alguém salva
do $$ begin
  alter publication supabase_realtime add table public.visitas;
exception when duplicate_object then null; end $$;

-- CADASTRE A EQUIPE (troque pelos e-mails reais):
-- insert into public.membros (email, papel) values
--   ('voce@empresa.com.br', 'admin'),
--   ('pesquisador1@empresa.com.br', 'pesquisador');
