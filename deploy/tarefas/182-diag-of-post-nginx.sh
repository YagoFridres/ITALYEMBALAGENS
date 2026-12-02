#!/usr/bin/env bash
# 02/12: diagnóstico (só leitura) — quando chegaram os POST /api/ofs hoje (log de acesso do nginx, sem dados pessoais)
source deploy/lib.sh
for f in /var/log/nginx/access.log /var/log/nginx/*access*.log; do [ -f "$f" ] && echo "arquivo: $f"; done | sort -u
echo "== POST /api/ofs e /api/assistente de hoje (hora do servidor) — ip mascarado"
cat /var/log/nginx/*access*.log 2>/dev/null | grep -E "02/Dec/2026" | grep -E "\"POST /api/(ofs|assistente|jarvis)[ ?\"]" | sed -E 's/^([0-9]+\.[0-9]+)\.[0-9]+\.[0-9]+/\1.x.x/' | awk '{print $1, $4, $6, $7, $9, $10, $(NF)}' | tail -60
echo "== tudo da mesma pessoa entre 13:33 e 13:36"
cat /var/log/nginx/*access*.log 2>/dev/null | grep -E "02/Dec/2026:(10|13):3[3-6]" | grep -vE "\.(js|css|png|jpg|svg|woff2?|ico)|/api/_cliente|/sw|/api/notif|/api/ping|/api/presenca" | sed -E 's/^([0-9]+\.[0-9]+)\.[0-9]+\.[0-9]+/\1.x.x/' | awk '{print $1, $4, $6, $7, $9}' | cut -c1-160 | head -150
echo "== pm2: linhas de criação de OF (últimas)"
pm2 logs pcp-pro --out --lines 30000 --nostream 2>/dev/null | grep -E "/api/ofs request received|OF NUM|POST OFS|duplicat|semelhante" | sed -E 's/[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+/<email>/g' | tail -30 | cut -c1-260
