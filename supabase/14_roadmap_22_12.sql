-- Roadmap do Organizador em 22/12: planilha com as lojas lado a lado e o que falta da coleta.
-- So ASCII: pode colar no SQL Editor. Pode rodar de novo sem duplicar.

-- r30: a planilha de 22/12 ja tem 46 cotacoes (Magalu e Martinello); falta Casas Bahia, Novalar e as faixas vazias
update public.tarefas set doc = doc || '{"titulo": "Cotar Casas Bahia e Novalar (ainda sem cota\u00e7\u00e3o) e as 88 faixas vazias: em 22/12 s\u00e3o 46 cota\u00e7\u00f5es e 31 de 119 faixas com valor", "quando": "2026-12-22"}'::jsonb where id = 'r30';

insert into public.tarefas (id, doc) values
 ('r33', '{"titulo": "Planilha padr\u00e3o no formato novo (no site): Mercado com as lojas lado a lado, filial com nome curto, cota\u00e7\u00e3o sem categoria em vermelho", "quando": "2026-12-22", "resp": "Bia e Poly", "status": "feito", "ordem": 11.8, "feitoEm": "2026-12-22T15:00:00Z"}'),
 ('r34', '{"titulo": "P\u00f4r a categoria (TV) na cota\u00e7\u00e3o da TV Samsung 65 (Magalu): sem categoria ela n\u00e3o entra em nenhuma faixa", "quando": "2026-12-22", "resp": "Bia e Poly", "status": "afazer", "ordem": 11.9}')
on conflict (id) do nothing;

select id, doc->>'quando' as quando, doc->>'titulo' as titulo, doc->>'status' as status from public.tarefas order by (doc->>'ordem')::numeric;
