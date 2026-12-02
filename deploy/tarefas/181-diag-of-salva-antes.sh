#!/usr/bin/env bash
# 02/12: diagnóstico (só leitura) — OF salva antes do usuário clicar em Salvar
source deploy/lib.sh
echo "== pedidos POST /api/ofs de hoje (horário UTC) com a origem"
pm2 logs pcp-pro --out --lines 40000 --nostream 2>/dev/null | grep -E "POST /api/ofs|/api/ofs request received|OF criada|OF-CRIAR|POST OFS|SEMELHANTE|semelhante|duplicat|ofs-post|X-OF|of_rapida|_assistente|pedidoLinguagem" | grep "2026-12-02" | sed -E 's/[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+/<email>/g' | tail -80 | cut -c1-300
echo "== linhas perto das 13:34 UTC (todas)"
pm2 logs pcp-pro --out --lines 60000 --nostream 2>/dev/null | grep -E "2026-12-02T13:3[2-6]" | sed -E 's/[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+/<email>/g' | cut -c1-260 | head -120
echo "== OF 5658"
sql -c "select numero, to_char(created_at at time zone 'America/Sao_Paulo','DD/MM HH24:MI:SS') criada, cli_id, descricao, qtd, status, deleted_at from ofs where numero in ('5657','5658','5659','5660') order by created_at;"
