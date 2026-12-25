-- Roadmap do Organizador em 25/12: target nas faixas sem cotacao e o que falta depois da nova coleta.
-- So ASCII: pode colar no SQL Editor. Pode rodar de novo sem duplicar. Nao muda o status das tarefas que ja existem.

-- r30: a coleta de Casas Bahia e Novalar virou as tarefas r35 a r39; sobra cotar o que continuar vazio
update public.tarefas set doc = doc || '{"titulo": "Depois de 27/12: cotar as faixas que continuarem vazias (na planilha elas aparecem com o target em it\u00e1lico cinza)", "quando": "2026-12-27"}'::jsonb where id = 'r30';

-- r32: a planilha final sai com o target ligado
update public.tarefas set doc = doc || '{"titulo": "Baixar a planilha final depois do \u00faltimo lan\u00e7amento: loja e cidade em Todas, \"Completar faixas sem cota\u00e7\u00e3o\" ligado; testar os links das fotos", "quando": "2026-12-27"}'::jsonb where id = 'r32';

insert into public.tarefas (id, doc) values
 ('r40', '{"titulo": "Target nas faixas sem cota\u00e7\u00e3o (planilha e relat\u00f3rio do site): % da loja na categoria, +24 e +36 pelo multiplicador da loja; it\u00e1lico cinza = estimado", "quando": "2026-12-25", "resp": "Bia e Poly", "status": "feito", "ordem": 11.95, "feitoEm": "2026-12-25T15:00:00Z"}')
on conflict (id) do nothing;

select id, doc->>'quando' as quando, doc->>'titulo' as titulo, doc->>'status' as status from public.tarefas order by (doc->>'ordem')::numeric;
