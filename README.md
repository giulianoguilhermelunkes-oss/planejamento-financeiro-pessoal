# Planejamento Financeiro Pessoal

Aplicação web em português para gestão de receitas, despesas, orçamento, investimentos, patrimônio, dívidas, reserva de emergência, metas e relatórios.

## Publicação

O site é publicado pelo GitHub Actions / GitHub Pages sempre que há atualização na branch `main`.

URL do projeto:
`https://giulianoguilhermelunkes-oss.github.io/planejamento-financeiro-pessoal/`

Após o primeiro envio, confirme em **Settings → Pages** que a origem está configurada para **GitHub Actions**. O workflow fica em `.github/workflows/deploy.yml`.

## Configurar o Supabase

1. Crie um projeto em https://supabase.com/.
2. No SQL Editor do projeto, execute o conteúdo de `supabase_setup_planejamento_financeiro.sql`.
3. Em Authentication → Providers, habilite Email.
4. Abra a aplicação, selecione **Configurar conexão / entrar** e informe Project URL e chave publishable (ou chave legada anon).
5. Em Authentication → URL Configuration, configure o endereço publicado como Site URL e Redirect URL.

## Segurança dos dados

- Este repositório e o código do site são públicos.
- Os registros financeiros não devem ser incluídos no repositório.
- A aplicação usa autenticação Supabase e a tabela aplica Row Level Security (RLS) por usuário.
- Use no navegador somente a chave publishable (ou anon). Nunca insira chaves `secret` ou `service_role` no HTML.
- Não desative RLS.
- Baixe backups JSON periodicamente e mantenha-os em local seguro.

## Utilização e limitações

A aplicação não importa extratos bancários automaticamente e não consulta cotações em tempo real. Valores de investimentos, bens, dívidas e rendimentos devem ser atualizados pelo usuário. Separe os registros da pessoa física dos controles financeiros de empresas.

