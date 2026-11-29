# LKS INVESTIMENTOS

Plataforma de gestão financeira e patrimonial para controle de receitas, despesas, orçamento, investimentos, patrimônio, dívidas, reserva de emergência, metas e relatórios.

## URLs e infraestrutura

- Site: https://giulianoguilhermelunkes-oss.github.io/planejamento-financeiro-pessoal/
- Repositório: https://github.com/giulianoguilhermelunkes-oss/planejamento-financeiro-pessoal
- Supabase Project Ref: `vucbssdoyjhyquofuahm`
- Região Supabase: `sa-east-1` (São Paulo)
- Projeto criado com custo cotado de US$ 0,00/mês, sem contratação de plano pago.
- O HTML contém somente a chave publicável do Supabase; nenhuma chave `secret` ou `service_role` é distribuída.

## Banco de dados e isolamento

O schema está em `supabase_setup_planejamento_financeiro.sql` e já foi aplicado ao projeto:
- `public.user_financial_data`: um documento financeiro JSONB por usuário autenticado;
- `public.user_devices`: identificadores de perfis de navegador/dispositivo por usuário.

As duas tabelas têm RLS ativo e políticas baseadas em `auth.uid()`. A tabela de dispositivos armazena um ID aleatório gerado no perfil do navegador, nome aproximado de navegador/sistema operacional, user-agent e data do último acesso. Não é uma identificação física garantida e não coleta localização.

## Autenticação

- Cadastro e login por e-mail e senha via Supabase Auth.
- Senhas nunca são armazenadas no HTML nem nas tabelas da aplicação.
- Recuperação de senha via `resetPasswordForEmail` e atualização via `updateUser`.
- Os dados locais são separados por ID autenticado, evitando misturar perfis na mesma instalação do navegador.

### Configuração necessária no Dashboard

No Supabase, abra **Authentication → URL Configuration** e configure:

- **Site URL:** `https://giulianoguilhermelunkes-oss.github.io/planejamento-financeiro-pessoal/`
- **Additional Redirect URLs:** adicione o mesmo endereço acima.

Confirme também em **Authentication → Providers → Email** que o provedor de e-mail está habilitado e que as confirmações de e-mail estão ativadas.

### Limitação de envio de e-mails no Free

O SMTP padrão do Supabase é destinado a desenvolvimento: envia somente para endereços de e-mail autorizados da equipe do projeto e possui limites restritos. Para permitir confirmação e recuperação de senha para qualquer Gmail, será necessário configurar SMTP externo. Não há SMTP externo contratado neste projeto. Não contrate serviços nem faça upgrade sem autorização expressa do proprietário.

## Publicação

O GitHub Actions publica o site quando há commits na branch `main`. Workflow: `.github/workflows/deploy.yml`.

## Segurança e operação

- Repositório público contém código e configuração pública, nunca dados financeiros pessoais.
- Nunca adicione chaves `secret` ou `service_role` ao HTML ou ao GitHub.
- Mantenha RLS habilitado; não compartilhe dados entre usuários no cliente.
- Faça backups JSON regulares. O plano gratuito não fornece backups gerenciados para download.
- Projetos Free podem ser pausados quando há baixa atividade; pode ser necessário restaurá-los no Dashboard.
- Não use o mesmo banco para finanças pessoais e movimentações de empresas ou fazendas.

