# J.A.R.V.I.S. — assistente do ERP

## Arquitetura (custo zero de API)

```
Navegador (texto ou voz)                     Servidor do ERP (HostGator)                 Computador da empresa (opcional)
- Web Speech API: reconhecimento pt-BR  -->  /api/assistente                             - Ollama + modelo aberto (qwen3:8b)
- speechSynthesis: voz pt-BR (masculina      _jarvisCerebro()                             - ponte.js (só aceita a chave secreta,
  quando o aparelho tiver: Antonio/Daniel)     1. IA local (function calling)    <---->     só /v1/chat/completions e /v1/models)
- VAD por volume + eco cancelado              2. roteador local com memória               - cloudflared (túnel gratuito) — avisa o
  (getUserMedia) para interromper             3. _jarvisLocal (motor antigo)                ERP o endereço em /api/jarvis/ponte
- modo de voz com orbe e estados            JARVIS_FERRAMENTAS (catálogo, só leitura)
```

* Sem a IA local o Jarvis funciona com o roteador local (mesmas ferramentas, memória de contexto).
* Com a IA local ligada ele entende perguntas livres e escolhe as ferramentas sozinho. Se o computador
  da IA cair, volta automaticamente para o roteador local.
* Financeiro (faturamento, vendas, comissões, custos, orçamentos, valores): só depois da senha do
  Financeiro digitada pelo usuário (ferramentas marcadas `financeiro: true` recusam sem ela).
* Ações que mudam dados (orçamento, compra): o Jarvis preenche a tela e **só salva/enviar quando o
  usuário clica** no botão. Nunca exclui nada.
* Limite por usuário: `configuracoes.jarvis_ia.limite_por_minuto` (padrão 30).
* Auditoria: `configuracoes.jarvis_auditoria` (últimos 500, só admin lê).
* Conversa: memória no servidor por usuário (some após 2 h). "Limpar conversa" apaga só a conversa.
  Áudio não é gravado nem guardado.

## Como pôr um módulo novo no Jarvis

Adicione um item em `JARVIS_FERRAMENTAS` (server.js): `nome`, `modulo`, `descricao`, `parametros`
(JSON Schema), `financeiro` e `executar(args, ctx)` devolvendo dados reais. A IA local passa a usar na hora.

## Ligar a IA local (gratuita)

1. No computador com placa de vídeo: copie `deploy/jarvis-ia/` e rode
   `powershell -ExecutionPolicy Bypass -File instalar-ia-local.ps1` como administrador.
2. No ERP: Jarvis › **🧠 Conectar IA local** › cole a chave mostrada no fim do instalador › Salvar.
3. O computador precisa ficar ligado. Com 8 GB de VRAM use `qwen3:8b`; com 12–16 GB `qwen3:14b`.

## Matriz de cobertura

| Módulo | Consulta | Análise | Ações | Observação |
|---|---|---|---|---|
| OFs / PCP | ✅ filtros por situação, empresa, cliente, vendedor, máquina, período | ✅ comparação de meses, ritmo, previsão, prioridades | ✅ abrir tela/OF | |
| Ficha / impressão da OF | ✅ como fazer | — | ✅ abrir tela | |
| Clientes / fornecedores | ✅ | — | ✅ abrir | |
| Estoque de chapas | ✅ por medida | — | ✅ abrir | |
| Tintas e colas | ✅ | ✅ abaixo do mínimo | ✅ abrir | |
| Compras de papelão | ✅ pendentes, por fornecedor | ✅ esquecidas > 30 dias | ✅ monta a compra (usuário salva/envia) | |
| Orçamentos | ✅ (senha) | — | ✅ monta o orçamento (usuário salva/PDF/e-mail) | |
| Faturamento / vendas | ✅ (senha) por empresa, período, clientes | ✅ melhor empresa, ano x ano, mês x mês | ✅ abrir relatórios | histórico desde 2011 pela planilha |
| Comissões | ✅ (senha) | — | ✅ abrir | |
| Central de Custos | ✅ (senha) mês | — | — | |
| Caixas perdidas | ✅ | ✅ máquina com mais perdas | ✅ abrir | |
| Qualidade / laudos / inconformidades | ✅ | — | ✅ abrir | |
| Roteiro de entrega | ✅ | — | ✅ abrir | |
| Qualidade dos dados | — | ✅ inconsistências | — | |
| Contas a pagar / receber | ❌ | ❌ | ❌ | o ERP não tem esse módulo |
| Exportar para Excel / gráficos pelo Jarvis | ❌ | | | próxima etapa (hoje: imprimir/copiar o resultado) |
