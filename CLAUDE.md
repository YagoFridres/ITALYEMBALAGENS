# CLAUDE.md — regras permanentes do projeto (PCP Pro / Italy Embalagens)

## REGRA PERMANENTE DO PROJETO JARVIS — CUSTO ADICIONAL ZERO

O JARVIS deve ter o máximo de inteligência, autonomia, precisão e capacidade técnica possível,
com **custo adicional obrigatório de R$ 0,00**. Vale para todas as atualizações futuras.

### Nunca, em nenhuma circunstância
- Contratar serviços pagos.
- Ativar faturamento automático, upgrades pagos ou cobrança por excedente.
- Cadastrar cartão de crédito.
- Usar APIs que possam gerar cobrança.
- Contratar hospedagem adicional paga ou aumentar o plano atual (VPS HostGator: 2 vCPU / 4 GB).
- Usar créditos promocionais temporários como solução permanente.
- Depender de computador pessoal ou da empresa ligado.
- Sacrificar o desempenho do ERP (modelos pesados não rodam no VPS; falha do Jarvis não pode afetar o ERP).

### Sempre
- Para tecnologia paga, procurar alternativa gratuita ou de código aberto.
- Antes de adotar qualquer tecnologia: verificar custo, segurança, desempenho, disponibilidade, condições de uso comercial
  e política de dados **na documentação oficial**.
- Usar vários provedores gratuitos quando vantajoso, respeitando termos, limites e privacidade (nunca contornar limites).
- Bloquear qualquer possibilidade de cobrança: parar antes do limite grátis (hoje 90%), trocar de provedor autorizado
  ou reduzir temporariamente as capacidades avançadas.
- Manter o funcionamento básico do JARVIS sem provedores externos (motor do sistema em `server.js`: `_jarvisLocal`, `_jarvisCerebro`).
- Preferir algoritmos tradicionais (regras, estatística, consultas) quando resolvem sem IA generativa.
- Dados da empresa só vão para provedores autorizados que não usam os dados para treino, e só o mínimo necessário;
  chaves de API ficam apenas no backend.
- Manter a interface minimalista e o sistema leve.
- Explorar continuamente alternativas gratuitas para: raciocínio, linguagem natural, voz, memória permanente,
  aprendizado com correções, conhecimento da empresa, contexto, documentos, multimodal, planejamento, autonomia,
  pesquisa, previsões, otimização industrial, uso de ferramentas, autocorreção, personalização e velocidade.

### Onde está hoje (04/12/2026)
- IA na nuvem grátis: Groq → Cerebras → Cloudflare Workers AI, com controle de limites (`_JV_PROV`, `_jvPodeUsar`,
  `_jvLLMNuvem`) e painel em Jarvis › Atalhos › Configurar inteligência. Gemini/OpenRouter grátis ficam fora de dados da empresa.
- Voz: Piper (fala) e whisper.cpp (ouvir) no próprio VPS; Groq Whisper só com autorização do administrador.
- Documentação: `docs/JARVIS.md`.

## DIRETRIZES — EVOLUÇÃO MÁXIMA DE INTELIGÊNCIA (permanentes)

- Um único Jarvis por fora; por dentro, especialistas (produção, comercial, financeiro, estoque, compras) usando os
  mesmos modelos gratuitos. Roteamento por complexidade: regra/consulta primeiro, IA só quando precisa (não gastar tokens).
- Nunca inventar clientes, OFs, máquinas, números, valores ou datas; nunca alterar números/datas em silêncio.
  Na dúvida, perguntar. Mostrar valor atual × valor proposto antes de mudar algo.
- Memória e aprendizado (apelidos, pronúncias, fatos, comandos, correções) ficam no banco; o usuário pode ver,
  editar e apagar. Conhecimento da empresa ensinado por um usuário só vale para todos depois de aprovado pelo admin.
  A memória nunca substitui regras oficiais do ERP.
- Inteligência proativa (alertas, previsões, briefings, automações) por regras e estatística no servidor, leve,
  só leitura, sem tokens de IA.
- Modo simulação nunca grava nada.
- Desempenho do ERP é prioridade absoluta: medir antes e depois de cada etapa; nada pesado no VPS.
- O Jarvis nunca altera código-fonte nem infraestrutura por conta própria.
- Autonomia para decisões técnicas reversíveis. **Pedir autorização** para: criar contas externas, configurar
  credenciais, enviar dados da empresa a terceiros, alterar regras de negócio, operações irreversíveis, mudanças
  relevantes de infraestrutura, publicar em produção.
- Trabalho em etapas, com ponto de restauração (commit) e testes reais. Relatório por etapa: implementado, testado,
  resultados, problemas, correções, impacto no desempenho, recursos usados, custo (R$ 0,00), limitações, próxima etapa.

## Outras regras do projeto
- Repositório público: nada de segredos ou dados de negócio em commits (dados vão para o banco via `/api/configuracoes`).
- Não mexer em produção nem fazer merge sem aprovação. Testar no servidor de teste sem salvar dados de teste.
- Responder ao usuário sempre em português.
