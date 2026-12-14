# Pesquisa de garantia estendida — cliente oculto

Site para os pesquisadores lançarem as visitas de cliente oculto (loja, produtos, preço da garantia de +12/+24/+36 meses, checklist e fotos) e para Marketing Ops baixar o relatório e a planilha no formato da planilha padrão (119 faixas).

- **Coleta**: uma visita por orçamento, com fotos da etiqueta e do orçamento.
- **Organizador**: tarefas da equipe em A fazer / Fazendo / Feito e as faixas que ainda faltam cotar em cada loja.
- **Roteiro**: Visita 1 = Básico, Visita 2 = Intermediário, Visita 3 = Premium.
- **Relatório**: tabela padrão por loja e do mercado, comparativo, checklist e uma ficha por visita. Baixa em `.xlsx`, `.csv` ou HTML (para salvar em PDF).

O site é estático (GitHub Pages). Os dados ficam no **Supabase**: banco, fotos e login por e-mail.

## Arquivos

| Arquivo | O que é |
|---|---|
| `index.html` | O site |
| `supa.js` | Liga o site ao Supabase (login, banco, fotos, downloads) |
| `config.js` | URL e chave pública do seu projeto Supabase |
| `supabase/schema.sql` | Tabelas, regras de acesso e bucket de fotos |
| `supabase/02_organizador.sql` | Tabela de tarefas do Organizador, com as tarefas iniciais |

## Configuração (uma vez)

### 1. Supabase
1. Crie um projeto em [supabase.com](https://supabase.com) (o plano gratuito serve).
2. Em **SQL Editor**, cole e rode o conteúdo de `supabase/schema.sql` e depois o de `supabase/02_organizador.sql`.
3. Ainda no SQL Editor, cadastre a equipe:
   ```sql
   insert into public.membros (email, papel) values
     ('voce@empresa.com.br', 'admin'),
     ('pesquisador1@empresa.com.br', 'pesquisador');
   ```
   Só esses e-mails conseguem ver e lançar visitas. `admin` também edita a capa do relatório.
4. Em **Project Settings → API**, copie a *Project URL* e a *anon public key* para o `config.js`.
5. Em **Authentication → URL Configuration**, coloque o endereço do site do GitHub Pages em *Site URL* e em *Redirect URLs* (ex.: `https://SEU-USUARIO.github.io/pesquisa-garantia-estendida/`).
6. Opcional: em **Authentication → Providers → Email**, desligue *Allow new users to sign up* e convide os pesquisadores por **Authentication → Users → Invite**.

### 2. GitHub Pages
1. Suba estes arquivos para o repositório.
2. Em **Settings → Pages**, escolha *Deploy from a branch*, branch `main`, pasta `/ (root)`.
3. Repositório privado só publica Pages nos planos pagos do GitHub (Pro, Team ou Enterprise).

## Uso
- O pesquisador abre o site, digita o e-mail e entra pelo link que recebe. É uma vez só por aparelho: o acesso fica salvo no navegador e se renova sozinho (só pede link de novo se a pessoa clicar em Sair, limpar os dados do navegador ou trocar de aparelho).
- A anon key no `config.js` é pública por natureza: quem protege os dados são as regras do `schema.sql` (só e-mails cadastrados em `membros` leem ou gravam).
- As fotos ficam num bucket público com nomes aleatórios: quem não tem o link não as encontra, mas quem tiver o link de uma foto consegue abri-la.
