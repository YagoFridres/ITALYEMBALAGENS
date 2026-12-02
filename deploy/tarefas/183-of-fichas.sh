#!/usr/bin/env bash
# 02/12: Ficha da OF (folha de produção com o desenho da caixa) — guarda o que foi preenchido para reaproveitar no pedido repetido
source deploy/lib.sh
sql <<'SQL'
create table if not exists of_fichas (
  id uuid primary key default gen_random_uuid(),
  of_id uuid not null unique,
  of_numero text,
  cliente_id uuid,
  produto_key text,
  dados jsonb default '{}'::jsonb,
  alterado_por text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);
create index if not exists of_fichas_cliente_idx on of_fichas (cliente_id, updated_at desc);
create index if not exists of_fichas_produto_idx on of_fichas (cliente_id, produto_key, updated_at desc);
grant all on of_fichas to anon, authenticated, service_role;
select 'ok' as of_fichas;
SQL
recarregar_api
