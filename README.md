# Planejamento Financeiro Pessoal

Aplicação web em português para gestão de receitas, despesas, orçamento, investimentos, patrimônio, dívidas, reserva de emergência, metas e relatórios.

## Acesso público

Endereço esperado do site:
`https://giulianoguilhermelunkes-oss.github.io/planejamento-financeiro-pessoal/`

O repositório e o código já estão publicados. Para liberar a hospedagem pública, faça a ativação única do GitHub Pages:

1. Abra **Settings → Pages** neste repositório.
2. Em **Build and deployment → Source**, selecione **GitHub Actions**.
3. Abra **Actions → Deploy to GitHub Pages** e clique em **Run workflow** na branch `main` (ou faça um novo commit).
4. Aguarde o workflow terminar com status **Success**. O link público aparecerá na tela **Settings → Pages**.

O workflow está salvo em `.github/workflows/deploy.yml` e fará novas publicações automaticamente a cada atualização da branch `main`.

## Configurar o Supabase

1. Crie um projeto em https://supabase.com/.
2. No SQL Editor do projeto, execute `supabase_setup_planejamento_financeiro.sql`.
3. Em Authentication → Providers, habilite Email.
4. Abra a aplicação, escolha **Configurar conexão / entrar** e informe Project URL e chave publishable (ou a chave legada anon).
5. Em Authentication → URL Configuration, cadastre o endereço público acima como Site URL e Redirect URL.

## Segurança dos dados

- O repositório e o código do site são públicos.
- Os registros financeiros não devem ser incluídos no repositório.
- A aplicação usa autenticação Supabase e a tabela aplica Row Level Security (RLS) por usuário.
- Use no navegador somente a chave publishable (ou anon). Nunca insira chaves `secret` ou `service_role` no HTML.
- Não desative RLS.
- Baixe backups JSON periodicamente e mantenha-os em local seguro.

## Utilização e limitações

A aplicação não importa extratos bancários automaticamente e não consulta cotações em tempo real. Valores de investimentos, bens, dívidas e rendimentos devem ser atualizados pelo usuário. Separe os registros da pessoa física dos controles financeiros de empresas.
