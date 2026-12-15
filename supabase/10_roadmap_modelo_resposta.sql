-- Roadmap do Organizador atualizado em 15/12: modelo de resposta do WhatsApp e o que esperar das respostas.
-- So ASCII: pode colar no SQL Editor. Pode rodar de novo sem duplicar.

update public.tarefas set doc = doc || '{"titulo": "Lan\u00e7ar cada resposta: colar o modelo preenchido + foto da garantia e do produto"}'::jsonb where id = 'r19';

insert into public.tarefas (id, doc) values
 ('r22', '{"titulo": "Modelo de resposta do WhatsApp no site (bot\u00e3o Copiar modelo de resposta)", "quando": "2026-12-15", "resp": "Bia e Poly", "status": "feito", "ordem": 5.2}'),
 ('r23', '{"titulo": "O que esperar das respostas: 12/24/36 meses, foto da garantia, foto do produto, nome do vendedor", "quando": "2026-12-15", "resp": "Bia e Poly", "status": "feito", "ordem": 5.3}'),
 ('r24', '{"titulo": "Conferir a cada noite: faixa sem os 3 valores ou sem foto volta para a repescagem", "quando": "2026-12-15", "resp": "Bia e Poly", "status": "afazer", "ordem": 6.7}')
on conflict (id) do nothing;

select id, doc->>'quando' as quando, doc->>'titulo' as titulo, doc->>'status' as status from public.tarefas order by (doc->>'ordem')::numeric;
