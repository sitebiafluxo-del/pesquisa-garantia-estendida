-- Corrige os acentos dos titulos das tarefas. So usa ASCII, entao nao estraga ao colar.
-- Mantem o status (A fazer / Fazendo / Feito) de cada tarefa.

update public.tarefas set doc = jsonb_set(doc, '{titulo}', '"Cada pesquisador entrar no site pelo link (uma vez s\u00f3)"'::jsonb) where id = 't07';
update public.tarefas set doc = jsonb_set(doc, '{titulo}', '"Lan\u00e7ar cada visita no site at\u00e9 1 hora depois"'::jsonb) where id = 't10';
update public.tarefas set doc = jsonb_set(doc, '{titulo}', '"Conferir os lan\u00e7amentos do dia"'::jsonb) where id = 't11';
update public.tarefas set doc = jsonb_set(doc, '{titulo}', '"Conferir os lan\u00e7amentos e as faixas que faltam"'::jsonb) where id = 't13';
update public.tarefas set doc = jsonb_set(doc, '{titulo}', '"Tudo lan\u00e7ado no site at\u00e9 as 20h"'::jsonb) where id = 't15';
update public.tarefas set doc = jsonb_set(doc, '{titulo}', '"Conferir lan\u00e7amentos e fotos"'::jsonb) where id = 't16';
update public.tarefas set doc = jsonb_set(doc, '{titulo}', '"Baixar o relat\u00f3rio e a planilha padr\u00e3o"'::jsonb) where id = 't17';
