-- Roadmap do Organizador: nova coleta so de Casas Bahia e Novalar em 23, 26 e 27/12.
-- So ASCII: pode colar no SQL Editor. Pode rodar de novo sem duplicar. Nao muda o status das tarefas que ja existem.
-- O roteiro (lojas, faixas e mensagens do WhatsApp) fica so na pasta da pesquisa, fora do site.

insert into public.tarefas (id, doc) values
 ('r35', '{"titulo": "23/12: mandar o roteiro de Casas Bahia e Novalar a P01, P02, P04, P05, P06, P07 e P08 (Casas Bahia de Rondon\u00f3polis: P01 de manh\u00e3, P02 \u00e0 tarde)", "quando": "2026-12-23", "resp": "Bia e Poly", "status": "afazer", "ordem": 12.1}'),
 ('r36', '{"titulo": "23/12: lan\u00e7ar as visitas do dia como Avulsa, cada faixa com os 3 valores e a foto do or\u00e7amento", "quando": "2026-12-23", "resp": "Bia e Poly", "status": "afazer", "ordem": 12.2}'),
 ('r37', '{"titulo": "26/12: mandar o roteiro do dia e lan\u00e7ar as visitas como Avulsa", "quando": "2026-12-26", "resp": "Bia e Poly", "status": "afazer", "ordem": 12.3}'),
 ('r38', '{"titulo": "26/12 \u00e0 noite: montar a repescagem de 27/12 com as faixas de 23 e 26/12 que ficaram sem pre\u00e7o ou sem foto", "quando": "2026-12-26", "resp": "Bia e Poly", "status": "afazer", "ordem": 12.4}'),
 ('r39', '{"titulo": "27/12: mandar o roteiro e a repescagem, lan\u00e7ar as visitas como Avulsa e conferir as fotos", "quando": "2026-12-27", "resp": "Bia e Poly", "status": "afazer", "ordem": 12.5}')
on conflict (id) do nothing;

select id, doc->>'quando' as quando, doc->>'titulo' as titulo, doc->>'status' as status from public.tarefas order by (doc->>'ordem')::numeric;
