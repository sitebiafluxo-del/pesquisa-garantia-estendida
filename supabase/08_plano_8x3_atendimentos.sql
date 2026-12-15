-- Plano 8 x 3 (14/12 noite): 1 loja por dia, ate 5 atendimentos de ate 6 faixas.
-- Atualiza os textos do Organizador e cria as tarefas novas. So ASCII: pode colar no SQL Editor.

update public.tarefas set doc = doc || '{"titulo": "Avisar os 8 pesquisadores do n\u00famero (P01 a P08), da cidade e da loja de 15/12"}'::jsonb where id = 'r05';
update public.tarefas set doc = doc || '{"titulo": "Mandar as listas e lan\u00e7ar os 36 atendimentos do dia"}'::jsonb where id = 'r06';
update public.tarefas set doc = doc || '{"titulo": "Noite: ver comprovantes (abaixo de 7 em cada 10 \u2192 refor\u00e7ar o pedido de or\u00e7amento)"}'::jsonb where id = 'r07';
update public.tarefas set doc = doc || '{"titulo": "Mandar as listas e lan\u00e7ar os 40 atendimentos do dia"}'::jsonb where id = 'r08';
update public.tarefas set doc = doc || '{"titulo": "Noite: ver pend\u00eancias de Rondon\u00f3polis e Maring\u00e1 \u2192 chamar o sobreaviso para 17/12"}'::jsonb where id = 'r09';
update public.tarefas set doc = doc || '{"titulo": "Mandar as listas e lan\u00e7ar os 40 atendimentos do dia"}'::jsonb where id = 'r10';

insert into public.tarefas (id, doc) values
 ('r16', '{"titulo": "Cadastrar em membros os e-mails dos 3 pesquisadores novos", "quando": "2026-12-15", "resp": "Bia e Poly", "status": "afazer", "ordem": 4.6}'),
 ('r17', '{"titulo": "Combinar 1 pessoa de sobreaviso em Rondon\u00f3polis para 17/12", "quando": "2026-12-15", "resp": "Bia e Poly", "status": "afazer", "ordem": 4.7}')
on conflict (id) do nothing;

select id, doc->>'titulo' as titulo, doc->>'status' as status from public.tarefas order by (doc->>'ordem')::numeric;
