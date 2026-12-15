-- Roadmap do Organizador atualizado em 15/12: plano 8 x 3, roteiro do dia por pesquisador, so Bia e Poly lancam.
-- So ASCII: pode colar no SQL Editor. Pode rodar de novo sem duplicar.

delete from public.tarefas where id = 'r16';  -- pesquisadores nao entram no site: sem cadastro de e-mail
update public.tarefas set doc = doc || '{"titulo": "Plano 8 \u00d7 3 no site: 1 loja por dia, atendimentos de at\u00e9 6 faixas"}'::jsonb where id = 'r02';

insert into public.tarefas (id, doc) values
 ('r18', '{"titulo": "Mandar o roteiro do dia a cada pesquisador (bot\u00e3o Roteiro do dia)", "quando": "2026-12-15", "resp": "Bia e Poly", "status": "afazer", "ordem": 5.5}'),
 ('r19', '{"titulo": "Lan\u00e7ar cada resposta com a foto do or\u00e7amento", "quando": "2026-12-15", "resp": "Bia e Poly", "status": "afazer", "ordem": 6.5}'),
 ('r20', '{"titulo": "Mandar o roteiro do dia a cada pesquisador (repescagem s\u00f3 depois de lan\u00e7ar o dia 15)", "quando": "2026-12-16", "resp": "Bia e Poly", "status": "afazer", "ordem": 7.5}'),
 ('r21', '{"titulo": "Mandar o roteiro do dia a cada pesquisador e avisar o sobreaviso", "quando": "2026-12-17", "resp": "Bia e Poly", "status": "afazer", "ordem": 9.5}')
on conflict (id) do nothing;

select id, doc->>'quando' as quando, doc->>'titulo' as titulo, doc->>'status' as status from public.tarefas order by (doc->>'ordem')::numeric;
