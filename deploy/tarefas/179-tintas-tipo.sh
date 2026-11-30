#!/usr/bin/env bash
# 30/11: o estoque de tintas passa a guardar também COLAS (coluna tipo: tinta | cola)
source deploy/lib.sh
sql <<'SQL'
alter table tintas_estoque add column if not exists tipo text default 'tinta';
update tintas_estoque set tipo = 'tinta' where tipo is null;
select tipo, count(*) from tintas_estoque group by tipo;
SQL
recarregar_api
