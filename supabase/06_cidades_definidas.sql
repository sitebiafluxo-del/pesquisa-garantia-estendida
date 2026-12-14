-- Cidades definidas em 14/12: marca a tarefa r04 como feita e cria a pendencia da Casas Bahia em Rondonopolis.
-- Arquivo so com ASCII (acentos em \uXXXX) para nao quebrar ao colar no SQL Editor.

update public.tarefas
set doc = doc || '{"titulo": "Cidades e filiais definidas: Rondon\u00f3polis, Maring\u00e1, Porto Velho, Ariquemes e Cacoal", "status": "feito", "feitoEm": "2026-12-14T20:00:00Z"}'::jsonb
where id = 'r04';

insert into public.tarefas (id, doc) values
 ('r15', '{"titulo": "Mandar print das lojas Casas Bahia de Rondon\u00f3polis (CEP 78700-000)", "quando": "2026-12-14", "resp": "Bia e Poly", "status": "afazer", "ordem": 4.5}')
on conflict (id) do nothing;

select id, doc->>'titulo' as titulo, doc->>'status' as status from public.tarefas where id in ('r04','r15');
