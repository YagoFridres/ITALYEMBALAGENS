#!/usr/bin/env bash
# 30/11: Estoque de Tintas — cadastro (custo por kg) e movimentos (compras, consumo, acertos)
source deploy/lib.sh
sql <<'SQL'
create table if not exists tintas_estoque (
  id uuid primary key default gen_random_uuid(),
  codigo text,
  descricao text not null,
  fornecedor text,
  cor text,
  custo_kg numeric default 0,
  estoque_kg numeric default 0,
  estoque_minimo_kg numeric default 0,
  ultima_compra date,
  obs text,
  ativo boolean default true,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);
create index if not exists tintas_estoque_codigo_idx on tintas_estoque (codigo);
create table if not exists tintas_movimentos (
  id uuid primary key default gen_random_uuid(),
  tinta_id uuid references tintas_estoque(id),
  tipo text not null,
  origem text,
  compra_ref text,
  qtd_kg numeric default 0,
  valor_kg numeric default 0,
  valor_total numeric default 0,
  saldo_depois numeric,
  data date default current_date,
  fornecedor text,
  nf text,
  pagamento text,
  frete text,
  obs text,
  usuario text,
  desfeito boolean default false,
  desfeito_por text,
  desfeito_em timestamptz,
  created_at timestamptz default now()
);
create index if not exists tintas_movimentos_tinta_idx on tintas_movimentos (tinta_id);
create index if not exists tintas_movimentos_data_idx on tintas_movimentos (data);
grant all on tintas_estoque, tintas_movimentos to anon, authenticated, service_role;
select 'ok' as tintas;
SQL
recarregar_api
