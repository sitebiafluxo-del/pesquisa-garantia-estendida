-- Organizador da pesquisa: tarefas "A fazer / Fazendo / Feito".
-- Rode no SQL Editor depois do schema.sql. Pode rodar de novo sem duplicar nada.

create table if not exists public.tarefas (
  id text primary key,
  doc jsonb not null,
  atualizado_por text,
  atualizado_em timestamptz not null default now()
);

drop trigger if exists carimbo_tarefa on public.tarefas;
create trigger carimbo_tarefa before insert or update on public.tarefas
  for each row execute function public.carimbo_visita();

alter table public.tarefas enable row level security;

drop policy if exists "membros leem tarefas" on public.tarefas;
drop policy if exists "membros criam tarefas" on public.tarefas;
drop policy if exists "membros alteram tarefas" on public.tarefas;
drop policy if exists "membros excluem tarefas" on public.tarefas;
create policy "membros leem tarefas"    on public.tarefas for select to authenticated using (public.eh_membro());
create policy "membros criam tarefas"   on public.tarefas for insert to authenticated with check (public.eh_membro());
create policy "membros alteram tarefas" on public.tarefas for update to authenticated using (public.eh_membro()) with check (public.eh_membro());
create policy "membros excluem tarefas" on public.tarefas for delete to authenticated using (public.eh_membro());

do $$ begin
  alter publication supabase_realtime add table public.tarefas;
exception when duplicate_object then null; end $$;

-- tarefas do calendário (entrega na sexta, 18/12/2026)
insert into public.tarefas (id, doc) values
 ('t01', '{"titulo":"Criar o banco no Supabase","quando":"2026-12-14","resp":"Marketing Ops","status":"feito","ordem":1}'),
 ('t02', '{"titulo":"Colocar o site no ar (GitHub Pages)","quando":"2026-12-14","resp":"Marketing Ops","status":"feito","ordem":2}'),
 ('t03', '{"titulo":"Escolher os 4 pesquisadores","quando":"2026-12-14","resp":"Marketing Ops","status":"afazer","ordem":3}'),
 ('t04', '{"titulo":"Cadastrar os e-mails dos pesquisadores no Supabase","quando":"2026-12-14","resp":"Marketing Ops","status":"afazer","ordem":4}'),
 ('t05', '{"titulo":"Definir cidade e filiais de cada loja","quando":"2026-12-14","resp":"Marketing Ops","status":"afazer","ordem":5}'),
 ('t06', '{"titulo":"Dividir as lojas entre os pesquisadores (sem repetir loja no mesmo dia)","quando":"2026-12-14","resp":"Marketing Ops","status":"afazer","ordem":6}'),
 ('t07', '{"titulo":"Cada pesquisador entrar no site pelo link (uma vez s\u00f3)","quando":"2026-12-14","resp":"Pesquisadores","status":"afazer","ordem":7}'),
 ('t08', '{"titulo":"Fazer uma visita de teste no site, com foto","quando":"2026-12-14","resp":"Pesquisadores","status":"afazer","ordem":8}'),
 ('t09', '{"titulo":"Rodada 1: Visitas 1, 2 e 3 do roteiro (3 visitas por pesquisador)","quando":"2026-12-15","resp":"Pesquisadores","status":"afazer","ordem":9}'),
 ('t10', '{"titulo":"Lan\u00e7ar cada visita no site at\u00e9 1 hora depois","quando":"2026-12-15","resp":"Pesquisadores","status":"afazer","ordem":10}'),
 ('t11', '{"titulo":"Conferir os lan\u00e7amentos do dia","quando":"2026-12-15","resp":"Marketing Ops","status":"afazer","ordem":11}'),
 ('t12', '{"titulo":"Visitas extras: cotar as faixas que faltam (3 por pesquisador)","quando":"2026-12-16","resp":"Pesquisadores","status":"afazer","ordem":12}'),
 ('t13', '{"titulo":"Conferir os lan\u00e7amentos e as faixas que faltam","quando":"2026-12-16","resp":"Marketing Ops","status":"afazer","ordem":13}'),
 ('t14', '{"titulo":"Visitas extras: cotar as faixas que faltam (3 por pesquisador)","quando":"2026-12-17","resp":"Pesquisadores","status":"afazer","ordem":14}'),
 ('t15', '{"titulo":"Tudo lan\u00e7ado no site at\u00e9 as 20h","quando":"2026-12-17","resp":"Pesquisadores","status":"afazer","ordem":15}'),
 ('t16', '{"titulo":"Conferir lan\u00e7amentos e fotos","quando":"2026-12-18","resp":"Marketing Ops","status":"afazer","ordem":16}'),
 ('t17', '{"titulo":"Baixar o relat\u00f3rio e a planilha padr\u00e3o","quando":"2026-12-18","resp":"Marketing Ops","status":"afazer","ordem":17}'),
 ('t18', '{"titulo":"Entregar a pesquisa","quando":"2026-12-18","resp":"Marketing Ops","status":"afazer","ordem":18}')
on conflict (id) do nothing;
