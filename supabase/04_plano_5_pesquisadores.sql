-- Plano aprovado: 5 pesquisadores. Atualiza os titulos das tarefas (so ASCII, nao estraga ao colar).

update public.tarefas set doc = jsonb_set(doc, '{titulo}', '"Escolher os 5 pesquisadores e dar a cada um o seu n\u00famero (01 a 05)"'::jsonb) where id = 't03';
update public.tarefas set doc = jsonb_set(jsonb_set(doc, '{titulo}', '"Rod\u00edzio das lojas (pronto no site)"'::jsonb), '{status}', '"feito"'::jsonb) where id = 't06';
update public.tarefas set doc = jsonb_set(doc, '{titulo}', '"Cada pesquisador entrar no site e escolher \"Eu sou Pesquisador 01 a 05\""'::jsonb) where id = 't07';
update public.tarefas set doc = jsonb_set(doc, '{titulo}', '"Dia 1: 3 visitas por pesquisador (Coleta, Minhas visitas)"'::jsonb) where id = 't09';
update public.tarefas set doc = jsonb_set(doc, '{titulo}', '"Dia 2: 3 visitas por pesquisador (listas j\u00e1 corrigidas)"'::jsonb) where id = 't12';
update public.tarefas set doc = jsonb_set(doc, '{titulo}', '"Dia 3: 3 visitas por pesquisador"'::jsonb) where id = 't14';
