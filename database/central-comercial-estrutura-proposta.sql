-- Draft for validation; not applied to production.
begin;
alter table public.exames add column if not exists renovacao_recomendada date;
alter table public.vendas add column if not exists entregue_em timestamptz;
alter table public.contatos add column if not exists realizado_em timestamptz, add column if not exists canal text, add column if not exists mensagem_registrada text;
create table public.oportunidades_comerciais (
 id uuid primary key default gen_random_uuid(),
 cliente_id uuid not null references public.clientes(id),
 categoria text not null check (categoria in ('aniversario','confirmacao','renovacao','orcamento','pos_venda','reativacao')),
 referencia text not null,
 consultor_id uuid not null default auth.uid() references public.equipe(id),
 data_retorno date not null,
 status text not null default 'pendente' check(status in ('pendente','sem_resposta','retorno_solicitado','reagendado','realizado','concluido')),
 contato_id uuid references public.contatos(id),
 criado_em timestamptz not null default now(),
 unique(cliente_id,categoria,referencia)
);
alter table public.oportunidades_comerciais enable row level security;
revoke all on public.oportunidades_comerciais from public, anon, authenticated;
-- Access grants and policies intentionally deferred until ownership and history RPC tests.
-- Existing exam and sales triggers remain untouched.
commit;
