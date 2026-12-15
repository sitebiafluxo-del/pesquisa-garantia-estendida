-- Inclui o 11 (pode rodar mesmo se o 11 ja foi rodado). Plano novo (15/12): 9 faixas por loja em 2 atendimentos; 3 lojas por dia em Rondonopolis e Maringa, 2 na Novalar.
-- So ASCII: pode colar no SQL Editor. Pode rodar de novo sem duplicar.

update public.tarefas set doc = doc || '{"titulo": "Plano 8 \u00d7 3 no site: 9 faixas por loja (2 atendimentos), 3 lojas por dia (2 na Novalar)"}'::jsonb where id = 'r02';
update public.tarefas set doc = doc || '{"titulo": "Avisar os 8 pesquisadores do n\u00famero (P01 a P08), da cidade e das lojas de 15/12, na ordem"}'::jsonb where id = 'r05';
update public.tarefas set doc = doc || '{"titulo": "Mandar os roteiros e lan\u00e7ar os 42 atendimentos do dia"}'::jsonb where id in ('r06', 'r08', 'r10');

insert into public.tarefas (id, doc) values
 ('r27', '{"titulo": "Casas Bahia de Rondon\u00f3polis: 2 visitas por dia, combinar hor\u00e1rios separados entre os pesquisadores", "quando": "2026-12-15", "resp": "Bia e Poly", "status": "afazer", "ordem": 5.45}'),
 ('r28', '{"titulo": "Maring\u00e1: as 2 lojas da Casas Bahia recebem 3 visitas por dia, sempre com outro vendedor", "quando": "2026-12-15", "resp": "Bia e Poly", "status": "afazer", "ordem": 5.46}'),
 ('r25', '{"titulo": "Plano novo no site: roteiro com as lojas do dia na ordem e 2 atendimentos por loja", "quando": "2026-12-15", "resp": "Bia e Poly", "status": "feito", "ordem": 5.1}'),
 ('r26', '{"titulo": "Se o roteiro antigo de 15/12 j\u00e1 foi enviado, mandar o novo (bot\u00e3o Roteiro do dia)", "quando": "2026-12-15", "resp": "Bia e Poly", "status": "afazer", "ordem": 5.4}')
on conflict (id) do nothing;

select id, doc->>'quando' as quando, doc->>'titulo' as titulo, doc->>'status' as status from public.tarefas order by (doc->>'ordem')::numeric;
