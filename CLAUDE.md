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

## Outras regras do projeto
- Repositório público: nada de segredos ou dados de negócio em commits (dados vão para o banco via `/api/configuracoes`).
- Não mexer em produção nem fazer merge sem aprovação. Testar no servidor de teste sem salvar dados de teste.
- Responder ao usuário sempre em português.
