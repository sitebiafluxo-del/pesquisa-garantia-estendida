-- Roadmap do Organizador em 18/12 (dia da entrega): links dos comprovantes prontos e o que falta para entregar.
-- So ASCII: pode colar no SQL Editor. Pode rodar de novo sem duplicar. Nao muda o status das tarefas que ja existem.

insert into public.tarefas (id, doc) values
 ('r29', '{"titulo": "Planilha com o link de cada foto e a aba Comprovantes (no site)", "quando": "2026-12-18", "resp": "Bia e Poly", "status": "feito", "ordem": 11.5, "feitoEm": "2026-12-18T19:30:00Z"}'),
 ('r30', '{"titulo": "Conferir se falta lan\u00e7ar visitas: a planilha de 18/12 s\u00f3 tem 9 cota\u00e7\u00f5es, todas da Magalu de Maring\u00e1", "quando": "2026-12-18", "resp": "Bia e Poly", "status": "afazer", "ordem": 11.6}'),
 ('r31', '{"titulo": "Conferir a visita do Fog\u00e3o Atlas Up Glass: comprovante \u00e9 s\u00f3 mensagem de WhatsApp e o hor\u00e1rio n\u00e3o bate", "quando": "2026-12-18", "resp": "Bia e Poly", "status": "afazer", "ordem": 11.7}'),
 ('r32', '{"titulo": "Baixar a planilha final depois do \u00faltimo lan\u00e7amento (loja e cidade em Todas) e testar os links", "quando": "2026-12-18", "resp": "Bia e Poly", "status": "afazer", "ordem": 13.5}')
on conflict (id) do nothing;

select id, doc->>'quando' as quando, doc->>'titulo' as titulo, doc->>'status' as status from public.tarefas order by (doc->>'ordem')::numeric;
