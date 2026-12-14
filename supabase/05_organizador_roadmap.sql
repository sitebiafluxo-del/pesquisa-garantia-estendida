-- Organizador pronto pelo roadmap. Troca as tarefas do modelo (t01 a t18) pelas novas.
-- Tarefas criadas por voces no site (outros ids) ficam como estao. So ASCII: nao estraga ao colar.

delete from public.tarefas where id ~ '^t[0-9]{2}$';

insert into public.tarefas (id, doc) values
 ('r01', '{"titulo": "Site no ar e acesso da Bia e da Poly", "quando": "2026-12-14", "resp": "Bia e Poly", "status": "feito", "ordem": 1, "feitoEm": "2026-12-14T18:00:00Z"}'),
 ('r02', '{"titulo": "Rod\u00edzio e listas de 8 faixas prontos no site", "quando": "2026-12-14", "resp": "Bia e Poly", "status": "feito", "ordem": 2, "feitoEm": "2026-12-14T18:00:00Z"}'),
 ('r03', '{"titulo": "Guia da pesquisa pronto", "quando": "2026-12-14", "resp": "Bia e Poly", "status": "feito", "ordem": 3, "feitoEm": "2026-12-14T18:00:00Z"}'),
 ('r04', '{"titulo": "Definir a cidade e as filiais de cada loja", "quando": "2026-12-14", "resp": "Bia e Poly", "status": "afazer", "ordem": 4}'),
 ('r05', '{"titulo": "Avisar os 5 pesquisadores do n\u00famero (01 a 05) e da 1\u00aa loja", "quando": "2026-12-14", "resp": "Bia e Poly", "status": "afazer", "ordem": 5}'),
 ('r06', '{"titulo": "Mandar as listas e lan\u00e7ar as 15 visitas do dia", "quando": "2026-12-15", "resp": "Bia e Poly", "status": "afazer", "ordem": 6}'),
 ('r07', '{"titulo": "Noite: ver \"Vendedor informou\" (abaixo de 60% \u2192 6 produtos)", "quando": "2026-12-15", "resp": "Bia e Poly", "status": "afazer", "ordem": 7}'),
 ('r08', '{"titulo": "Mandar as listas e lan\u00e7ar as 15 visitas do dia", "quando": "2026-12-16", "resp": "Bia e Poly", "status": "afazer", "ordem": 8}'),
 ('r09', '{"titulo": "Noite: menos de 170 faixas cotadas \u2192 chamar o 6\u00ba pesquisador", "quando": "2026-12-16", "resp": "Bia e Poly", "status": "afazer", "ordem": 9}'),
 ('r10', '{"titulo": "Mandar as listas e lan\u00e7ar as 15 visitas do dia", "quando": "2026-12-17", "resp": "Bia e Poly", "status": "afazer", "ordem": 10}'),
 ('r11', '{"titulo": "Tudo lan\u00e7ado no site at\u00e9 as 20h", "quando": "2026-12-17", "resp": "Bia e Poly", "status": "afazer", "ordem": 11}'),
 ('r12', '{"titulo": "Conferir lan\u00e7amentos e fotos", "quando": "2026-12-18", "resp": "Bia e Poly", "status": "afazer", "ordem": 12}'),
 ('r13', '{"titulo": "Salvar o relat\u00f3rio em PDF e baixar a planilha padr\u00e3o", "quando": "2026-12-18", "resp": "Bia e Poly", "status": "afazer", "ordem": 13}'),
 ('r14', '{"titulo": "Entregar a pesquisa", "quando": "2026-12-18", "resp": "Bia e Poly", "status": "afazer", "ordem": 14}')
on conflict (id) do nothing;
