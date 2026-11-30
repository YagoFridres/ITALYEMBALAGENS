#!/usr/bin/env bash
# 30/11: quais regras de "não pode repetir" existem no estoque de chapas (chapa/retalho novo estava caindo em um existente)
source deploy/lib.sh
sql <<'SQL'
select indexname, indexdef from pg_indexes where tablename = 'chapas_estoque_v2' order by indexname;
select conname, pg_get_constraintdef(oid) from pg_constraint where conrelid = 'chapas_estoque_v2'::regclass;
SQL
