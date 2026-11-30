#!/usr/bin/env bash
# 30/11: chapa/retalho NOVO com a mesma medida de um existente estava sendo barrado pelo banco (e acabava "juntando" no existente).
# Troca a regra "não pode repetir" por um índice normal; o sistema agora só AVISA e a pessoa escolhe somar ou criar nova.
source deploy/lib.sh
sql <<'SQL'
drop index if exists chapas_estoque_v2_forn_nom_tam_tipo_uk;
create index if not exists chapas_estoque_v2_forn_nom_tam_idx on chapas_estoque_v2 (fornecedor, nomenclatura, tamanho);
select indexname from pg_indexes where tablename = 'chapas_estoque_v2' order by indexname;
SQL
recarregar_api
