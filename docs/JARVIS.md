# J.A.R.V.I.S. — assistente do ERP

## IA na nuvem gratuita (04/12/2026)

Ordem: Groq → Cerebras → Cloudflare Workers AI → IA local (se houver) → motor do sistema (sempre funciona).
Cada provedor para em 90% do limite grátis; erro 429/401/403 pausa o provedor e passa para o próximo.
Gemini e OpenRouter (grátis) ficam fora das perguntas com dados da empresa. Chaves só no servidor
(`configuracoes.jarvis_ia_segredos`, nunca devolvido pela API). Painel: Jarvis › Atalhos › Configurar inteligência.

| Opção | Custo | Cartão | Limite grátis | Uso no Jarvis |
|---|---|---|---|---|
| Groq (gpt-oss-120b / llama-3.3-70b) | R$ 0 | não | 30/min, 1.000/dia, 200 mil tokens/dia | IA principal |
| Groq Whisper large v3 turbo | R$ 0 | não | 7.200 s/hora, 28.800 s/dia | voz → texto (se autorizado) |
| Cerebras | R$ 0 | não | ~1 mi tokens/dia | reserva |
| Cloudflare Workers AI | R$ 0 | não | 10 mil neurons/dia (passou, falha; não cobra) | reserva |
| Gemini / OpenRouter grátis | R$ 0 | não | baixo | só perguntas gerais (privacidade) |
| Oracle Always Free | R$ 0 | sim | Arm até 2 OCPU / 12 GB | não usado |

## Etapa 1 — memória, automações, alertas, feedback e laboratório (04/12/2026, só regras, R$ 0,00)

* **Memória** (`configuracoes.jarvis_memoria`): ensinar falando — "quando eu falar Ripke é o cliente Móveis Ripke"
  (confere no cadastro; não inventa cliente), "lembra que …", "o que você aprendeu", "esquece 2 / esquece Ripke".
  "… para todos" vale para a empresa depois que o admin aprova. Apelidos são trocados antes de entender a frase
  (servidor `_jvMemAplicar` e navegador `aplicarMem`). Fatos vão para a IA como complemento (o sistema prevalece).
  Tela: Jarvis › Atalhos › Memória e automações (ver, editar, apagar, aprovar).
* **Automações** (`jarvis_automacoes`): "me manda todo dia às 8h as OFs atrasadas", "de segunda a sexta às 17h …",
  "me avisa quando a OF 4706 for concluída" (confere a cada 30 min e avisa quando a resposta muda). Sempre pergunta
  "posso criar?". Só consultas, sem IA (`semIA`), rodam no servidor 24 h (`_jvAgendaTick`, 1 checagem/min).
* **Avisos** (`jarvis_notificacoes`): sino no topo do Jarvis e ponto no botão flutuante; "limpar avisos".
* **Alertas proativos** (`jarvis_alertas`): a cada 30 min, das 6h às 21h, por regras (`_jvGerarAlertas`).
* **Feedback** 👍/👎 em cada resposta (`jarvis_feedback`).
* **Laboratório** (admin, `jarvis_lab`): perguntas, tempo médio, lentas, quem respondeu, ferramentas, voz,
  feedback, memória, automações, alertas, memória do servidor. Só dados reais.

## Etapas 2 a 5 (04/12/2026) — tudo grátis, leve, só leitura

* **IA na nuvem grátis**: Cloudflare Workers AI (Llama 3.3 70B para texto; Llama 4 Scout para imagem). Roteamento por
  complexidade: regras primeiro (instantâneo, sem gastar limite); IA só para análise, "por quê", sugestões ou quando as
  regras não entendem. Para em 90% do limite; no plano Workers Free nunca cobra.
* **Enxerga todo o sistema**: `consultar_dados` / `colunas_da_tabela` (tabelas liberadas, campos sensíveis fora; valores em
  dinheiro só com a senha do Financeiro — `_jvSemValores`), `variacao_entre_periodos`, `curva_abc`, `perfil_cliente`.
* **Produção**: `capacidade_maquinas` (ritmo real 30 dias, gargalo, OFs em risco), `simular_fila` (só proposta: urgentes
  primeiro e agrupando tipo + cores para trocar menos a máquina).
* **Comercial**: `clientes_sumidos`, `compras_atrasadas`, `precos_parecidos` (OFs + orçamentos), `orcamentos_sem_resposta`,
  `meta_mes` ("a meta do mês é 1,5 milhão" — admin com senha).
* **Foto da OF**: retirado da tela em 05/12 (a pedido — as OFs em papel variam demais). O endpoint `/api/jarvis/ler-of` ficou sem uso.

## Tudo falando (05/12/2026) — para usar no carro, só conferindo no fim

* **Orçamento numa frase**: "faz um orçamento pro Móveis Ripke na onda B, item 1 mil caixas 201 de 400 por 500 por 600,
  item 2 quinhentas caixas tipo 200 de 300 por 200 por 150 na onda C, margem 30, nome caixas cozinha, observação
  pagamento 28 dias". Vários itens (`item 2`, `outra caixa`, `;`), onda por item, parâmetros valem para todos os itens,
  nome e observação. O que não foi falado usa o padrão; só pergunta o que falta de verdade.
* **Compra numa frase**: "faz uma compra de chapa da Trombini: 200 chapas 1660 por 2620 papel CHAB21 a 3,10; outra medida
  100 chapas 1200 por 1800 papel FCM07 a 2,85" (fornecedor por som parecido, vários itens, papel, valor do m²).
* **Perda / inconformidade**: "registra uma perda na OF 4319, 30 caixas na impressora 3, motivo borrou a impressão,
  operador João" → tela "Registrar Perda / Inconformidade" (vai para caixas perdidas).
* **Laudo**: "faz o laudo da OF 4319" → abre já preenchido pela OF/último laudo do produto; depois "gramatura 420, coluna 5,2,
  mullen 12, nota fiscal 1234 e inspetor Carlos".
* **OF numa frase**: "lança uma OF para a Móveis Ripke, 3.500 caixas quatro tampas, produto caixa ripke 5, entrega dia 20,
  na impressora 3" — o tipo falado não é trocado pela estimativa automática do produto.
* **Fala → campo**: números como o reconhecimento escreve ("50.000", "400, 500, 600.", "dois mil e 500", "três e dez"),
  "pular" em qualquer pergunta, "sim é esse" nunca vira texto de campo, "2 craft" = DUPLO KRAFT. Só quando as regras não
  entendem, `/api/jarvis/entender` pede à IA grátis para reescrever a resposta no formato do campo (máx. 40 tokens, nunca inventa).
* Em todos: no fim o Jarvis **lê tudo o que ficou inserido** (itens, medidas, preços, totais por onda, fornecedor, testes…)
  e só salva/registra quando a pessoa diz "sim". "Voltar" corrige, "não" deixa a tela aberta sem salvar.
* **Alertas** a cada 30 min incluem OFs em risco, gargalo, clientes sumidos e compras atrasadas.
* **Lista em Excel** (botão nas respostas, feito no navegador) e **conversa continua em outro aparelho** (`/api/jarvis/historico`).
* Laboratório (admin): `/api/jarvis/ferramenta` testa qualquer ferramenta.

## Conhecimento profundo (05/12/2026) — por regras, sem gastar IA

* **OF pelo número** ("me fala da OF 4319"): ficha completa (situação, produto, tipo, quantidade, produzidas/perdidas,
  entrega, produção prevista, máquinas e por onde passou, chapa, cores, pedido, observação, perdas, laudo; valores só com
  senha). Depois: "muda a entrega para dia 20", "passa para a IMP 02", "marca como urgente", "coloca na observação …"
  → mostra **atual × novo** e só grava com "sim" (PATCH da própria tela, com auditoria). Quantidade/produto/valor: abre a OF.
  "abre ela", "imprime a ficha", "conclui ela" (conclusão continua com confirmação da quantidade).
* **OFs por situação**: em aberto, atrasadas, concluídas (mais recentes primeiro) e canceladas; cliente achado no meio da
  frase ("ofs da Ripke em aberto"). Sem dizer a situação: separa em aberto / atrasadas / concluídas / canceladas.
* **Estoque**: total de chapas e m², por fornecedor e papel, abaixo do mínimo; **valor estimado em R$** (senha) =
  m² × preço do m² da última compra do mesmo papel e fornecedor (o estoque não guarda preço por chapa).
* **Entradas e saídas** de chapas por período/medida (chapas_estoque_movimentos_v2), por origem e quem lançou.
* **Compras de papelão**: última (com itens), pendentes, por fornecedor/número/período (valores com senha).
* **Orçamentos** (senha): quantos, valor, por status, quantos viraram OF, por cliente/período.
* Por escrito o assistente de cadastro fica no chat (pergunta por escrito); por voz usa o painel pequeno sobre a tela.

## Entidades, ficha do cliente, auditoria e catálogo (07/12/2026) — por regras, sem IA

* **Cliente por aproximação** (`_jvResolverCliente`): índice leve dos nomes (cadastro + OFs, refeito a cada 10 min), peso
  por raridade da palavra (BM25 simplificado), prefixo e trigramas para erro de digitação/escuta e plural. Ambíguo → pergunta
  qual. Usado em ficha, vendas, OFs do cliente e na IA (`achar_cliente`).
* **Ficha do cliente**: cadastro, vendedor, OFs por situação, cliente desde / última OF / frequência, produtos que mais pede
  (último preço com senha), máquinas, OFs em aberto; vendas mês/ano/12 meses com senha.
* **Vendas por cliente** ("quanto vendemos em novembro pra X"): mesma base do relatório oficial (`_relatoriosFetchOfsConcluidas`).
* **Auditoria** ("faz uma auditoria"): só leitura — OFs sem empresa/cliente/entrega/máquina/quantidade, entrega 30+ dias antes
  do lançamento, concluídas sem valor/sem data, abertas há 90+ dias, número repetido, clientes duplicados/sem cidade/fora do cadastro.
* **Catálogo** ("o que você sabe fazer"): montado das próprias ferramentas (`JARVIS_FERRAMENTAS`) — ferramenta nova entra sozinha.
* **Várias OFs numa mensagem** (uma por linha, ";" ou "outra OF …"): lança uma de cada vez, herdando o cliente; "outra OF para o
  mesmo cliente …" usa o cliente da última OF.

### Matriz de cobertura (o que já responde de verdade)

| Módulo | Situação | Exemplos |
|---|---|---|
| OFs / PCP | completo | OFs em aberto/atrasadas/concluídas/canceladas por cliente, empresa, máquina, período; ficha da OF + alterar entrega/máquina/urgência/obs com confirmação |
| Clientes | completo | ficha do cliente, achar por nome aproximado, sumidos, perfil |
| Vendas / faturamento | completo (senha) | por período, empresa, cliente; meta do mês |
| Estoque de chapas | completo | por medida, total, valor estimado (senha), entradas e saídas |
| Compras de papelão | completo | última, pendentes, por fornecedor, itens |
| Orçamentos | completo (senha) | quantos, valor, status, por cliente; montar por voz/texto |
| Produção / máquinas | completo | produção por período, capacidade, gargalo, fila sugerida |
| Perdas / inconformidades / laudos | parcial | registrar por voz; consultas via `consultar_dados` |
| Comissões | parcial | só pela IA com `consultar_dados` (senha) |
| Facas e clichês | parcial | consulta genérica; reaproveitamento ainda não |
| Contas a pagar/receber | indisponível | o ERP não tem |
| Suíte de 1.000 perguntas | não feito | laboratório atual mede uso real; suíte grande fica para a próxima etapa |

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

## PCP pelo Jarvis — OFs por Máquina (07/12)
- Entende, de uma ou várias OFs, junto ou separado: máquina ("máquina 01" = "IMP 01", Riscador, Rotativa), dia na máquina
  (`dia_programacao`, o "dia agendado" da tela), entrega (`data_entrega`, só quando a frase diz "entrega"), urgência
  ("é urgente" / "não é urgente") e sequência ("em sequência 5740 5741", "primeiro", "em 3º lugar", "depois da 5740",
  "no fim", "troca a 5740 com a 5741"). Funciona também sem verbo: "OF 5738 IMP 01 dia 10 urgente".
- Se faltar algo ("muda a 5738 de máquina e dia") pergunta e completa com a resposta seguinte ("IMP 01 dia 10").
- Sempre mostra atual × novo e avisos (dia depois da entrega, papel previsto depois, fim de semana, OF urgente fica no topo)
  e só grava no "sim". Grava pelos mesmos endpoints da tela (PATCH /api/ofs/:id, /urgente) e a sequência com a
  mesma fila da tela (`window.dsOfmaqApi` → POST /api/ofmaq/sequencia).
- "Qual a fila da IMP 05 amanhã" mostra a fila exatamente como a tela calcula.
- Servidor: `_jvRotaPcp` (antes da IA). Cliente: `pcpExecutar`, `pcpMostrarFila`.
