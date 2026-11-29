-- PLANEJAMENTO FINANCEIRO PESSOAL
-- Banco: Supabase / PostgreSQL
-- Execute este script uma única vez no SQL Editor do seu projeto Supabase.
-- O desenho usa uma linha JSONB por usuário; RLS impede acesso aos dados de outros usuários.

create table if not exists public.user_financial_data (
    user_id uuid primary key references auth.users (id) on delete cascade,
    data jsonb not null default '{}'::jsonb,
    updated_at timestamptz not null default pg_catalog.now(),
    constraint user_financial_data_data_is_object
        check (pg_catalog.jsonb_typeof(data) = 'object')
);

-- Atualiza a versão do registro a cada alteração. O HTML usa esse valor para
-- detectar quando outro dispositivo gravou uma versão mais recente.
create or replace function public.set_user_financial_data_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
    new.updated_at := pg_catalog.now();
    return new;
end;
$$;

drop trigger if exists set_user_financial_data_updated_at
    on public.user_financial_data;

create trigger set_user_financial_data_updated_at
before update on public.user_financial_data
for each row
execute function public.set_user_financial_data_updated_at();

-- Segurança: nenhuma permissão para visitantes anônimos.
grant usage on schema public to authenticated;
alter table public.user_financial_data enable row level security;
revoke all on table public.user_financial_data from anon, authenticated;
grant select, insert, update, delete on table public.user_financial_data to authenticated;

drop policy if exists "Users can read only their financial data"
    on public.user_financial_data;
create policy "Users can read only their financial data"
on public.user_financial_data
for select
to authenticated
using ((select auth.uid()) = user_id);

drop policy if exists "Users can insert only their financial data"
    on public.user_financial_data;
create policy "Users can insert only their financial data"
on public.user_financial_data
for insert
to authenticated
with check ((select auth.uid()) = user_id);

drop policy if exists "Users can update only their financial data"
    on public.user_financial_data;
create policy "Users can update only their financial data"
on public.user_financial_data
for update
to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

drop policy if exists "Users can delete only their financial data"
    on public.user_financial_data;
create policy "Users can delete only their financial data"
on public.user_financial_data
for delete
to authenticated
using ((select auth.uid()) = user_id);

comment on table public.user_financial_data is
    'Documento JSONB do Planejamento Financeiro Pessoal, isolado por usuário via RLS.';
comment on column public.user_financial_data.data is
    'Contém receitas, despesas, transferências, investimentos, patrimônio, dívidas, metas, orçamento, snapshots e configurações.';