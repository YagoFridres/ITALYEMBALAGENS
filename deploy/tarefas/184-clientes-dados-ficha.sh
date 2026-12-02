#!/usr/bin/env bash
# 02/12: campos novos no cliente para a ficha da OF sair completa (nome fantasia, CEP, entrega, contato do comprador, horário…)
source deploy/lib.sh
sql <<'SQL'
alter table clientes add column if not exists fantasia text;
alter table clientes add column if not exists cep text;
alter table clientes add column if not exists pagto text;
alter table clientes add column if not exists codigo text;
alter table clientes add column if not exists ie text;
alter table clientes add column if not exists contato text;
alter table clientes add column if not exists endereco_entrega text;
alter table clientes add column if not exists ponto_referencia text;
alter table clientes add column if not exists contato_comprador text;
alter table clientes add column if not exists horario_recebimento text;
alter table clientes add column if not exists entrega_por text;
alter table clientes add column if not exists transportadora text;
alter table clientes add column if not exists pedido_feito_por text;
alter table clientes add column if not exists enviar_laudo boolean default false;
alter table clientes add column if not exists paletizar boolean default false;
alter table clientes add column if not exists obs_ficha text;
alter table clientes add column if not exists obs_ficha_alerta text;
select count(*) as clientes from clientes;
SQL
recarregar_api
