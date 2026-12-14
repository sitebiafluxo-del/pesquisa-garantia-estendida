-- Casas Bahia nao tem loja em Rondonopolis: a pendencia r15 deixa de existir.
delete from public.tarefas where id = 'r15';
select count(*) as tarefas_r15 from public.tarefas where id = 'r15';
