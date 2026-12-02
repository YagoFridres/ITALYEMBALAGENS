#!/usr/bin/env bash
# 02/12: Laudos de Qualidade (certificado ABPO) — cada laudo guarda todos os campos editáveis em "dados"
source deploy/lib.sh
sql <<'SQL'
create table if not exists laudos_qualidade (
  id uuid primary key default gen_random_uuid(),
  numero text,
  empresa text,
  of_id uuid,
  of_numero text,
  cliente_id uuid,
  cliente text,
  referencia text,
  nf text,
  data_fabricacao date,
  aprovado boolean default true,
  dados jsonb default '{}'::jsonb,
  criado_por text,
  alterado_por text,
  excluido boolean default false,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);
create index if not exists laudos_qualidade_cliente_idx on laudos_qualidade (cliente_id);
create index if not exists laudos_qualidade_of_idx on laudos_qualidade (of_id);
create index if not exists laudos_qualidade_created_idx on laudos_qualidade (created_at desc);
grant all on laudos_qualidade to anon, authenticated, service_role;
select 'ok' as laudos;
SQL
recarregar_api
