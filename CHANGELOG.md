# Changelog

Todas as alterações relevantes do **FRAMEWORK-AGENTES-IA** serão documentadas neste arquivo.

O formato baseia-se em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.0.0/) e este projeto adere ao [Versionamento Semântico](https://semver.org/lang/pt-BR/).

---

## [Não lançado]

### ✨ Adicionado (F-25: comando `/conectores`)
- Comando novo `/conectores`: lista o que está ligado no projeto (conectores, pacotes, habilidades da conta claude.ai, publicação de páginas, Chrome), conta o uso nos registros locais (só nomes, sem texto de conversa), sugere o que desligar e, só com aprovação escrita, desliga na configuração local do projeto; rodado de novo, religa. No Antigravity e no Codex só lista e sugere.
- `/triagem`, `/iniciar-projeto` e `/conformidade` o sugerem no fechamento. Pacote de comandos 0.9.0. **Quem já instalou os comandos precisa rodar o instalador de novo.**
- `manual/COMANDOS.md`, `manual/COMO-USAR.md`, `manual/COMO-FUNCIONA.md`, `README.md`, `INSTALAR.md` e `agentes/` passam a citar 6 comandos.
- Primeiro teste em outro projeto real: sugeriu sem alterar nada e, depois da aprovação, desligou 4 conectores e 2 pacotes, que não carregaram em conversa nova. Dele saíram três ajustes na contagem: habilidades da conta claude.ai gravadas com o prefixo `anthropic-skills:` (o padrão não as achava), o mesmo uso repetido em dois arquivos conta uma vez, e outras pastas de trabalho do projeto entram na soma. No religar, uma trava barrou a conferência do arquivo pelo terminal (e o assistente parou, como devia): o comando agora confere só pela leitura e pela conversa nova. Religar também testado: o que foi religado voltou e o resto seguiu desligado (critério de pronto de `docs/escopo-conectores.md` cumprido). No Antigravity e no Codex o comando **não foi testado**.
- Acrescentado depois do teste, a pedido: o comando avisa quais habilidades da conta claude.ai ficam sem uso quando o conector delas é desligado. Testado no Claude Code com um conector já desligado. Origem: uso real neste repositório (`docs/medicao-consumo.md`, Seção 6).

### 📊 Medição (peso do ambiente antes e depois de desligar o que não é usado)
- `docs/medicao-consumo.md`, Seção 6: neste repositório, desligar por configuração os conectores, pacotes, habilidades e publicação de páginas sem uso baixou a entrada da 1ª resposta de 55–60 mil para 34 mil tokens (1 sessão "depois"; limites declarados no documento).

### ✨ Alterado (F-24: modelo recomendado no fim de cada tarefa)
- Toda resposta de encerramento termina com `Próxima tarefa: … — Modelo recomendado: leve | intermediário | mais capaz (motivo)`, e a Nota de Andamento passa a ter 5 campos (o novo é o modelo recomendado): `core/CONTINUIDADE.md`, `procedimentos/` (encerramento e retomada), `templates/projeto-novo/`, `modelos/`, `ECONOMIA-DE-TOKENS.md` e o manual.
- Um só conjunto de nomes para os níveis de modelo: **mais capaz**, **intermediário** e **leve** (também em `procedimentos/PLANEJAMENTO-DE-IMPLEMENTACAO.md` e `agentes/CODEX.md`).
- `profiles/CONFORMIDADE.md` v0.7.2: A-12 pede o 5º campo em registros a partir de 04/12/2026.
- Os 5 comandos (pacote 0.8.0) terminam com a mesma linha, e o "modelo para rodar" de cada um usa os mesmos três nomes; `manual/COMANDOS.md` e `manual/COMO-USAR.md` explicam a linha. **Quem já instalou os comandos precisa rodar o instalador de novo.**
- Projetos já criados não mudam sozinhos: a linha vale nos novos e nos que atualizarem o próprio `AGENTS.md`.
- Origem: uso real (a resposta não dizia qual modelo usar na tarefa seguinte).

### 🔧 Corrigido (F-23: modelo de projeto novo, conformidade e trava de edição)
- Modelo `templates/projeto-novo/`: o `AGENTS.md` já nasce com precedência, as regras R01–R12, a classificação de risco R0–R4 e a justificativa de dependências (R09); nota de andamento em **todo** encerramento (no commit se o item terminou, também em `docs/PENDENCIAS.md` se ficou pela metade); **um item por commit** com o ID no título; coluna `Risco` na fila; `docs/PENDENCIAS.md` sem "Agora/Próximas" (o que será feito fica só na fila). `CLAUDE.md`, `fechar-sessao` e `retomar-sessao` alinhados.
- `/iniciar-projeto`: o que faltou definir vira item `aberto` em `docs/fila.md`, sem duplicar em `docs/PENDENCIAS.md`.
- Todos os agentes (Claude Code, Antigravity, Codex): editar arquivos só pela ferramenta de edição, nunca por script no terminal, e nunca contornar trava ou confirmação (`AGENTS.md` da raiz, modelo, `/escopo`, `/iniciar-projeto`).
- `profiles/CONFORMIDADE.md` v0.7.1: A-12 aceita a nota no topo de `docs/PENDENCIAS.md`; A-13 não conta o commit inicial do projeto. Pacote de comandos 0.7.0.
- Origem: teste real no Projeto a (03/12/2026).

### ✨ Adicionado (F-16: comandos do framework no Antigravity e no Codex)
- Os 5 comandos rodam também no **Google Antigravity** e no **OpenAI Codex**, com o mesmo `SKILL.md` (parágrafo "Conforme a ferramenta"; no Codex o comando se chama com `$`, ex.: `$triagem`). O `/escopo` deixa de depender do modo de planejamento do Claude: sem ele, nenhuma edição antes da aprovação escrita. Pacote de comandos 0.5.0.
- Instalador (`instalar.ps1` / `instalar.sh`) instala nas 3 ferramentas (`.claude/skills`, `.gemini/config/skills`, `.agents/skills`, conferidos na documentação oficial em 30/11/2026), detecta quais existem no computador e aceita `-Ferramentas` / `--ferramentas`. `-Destino` passa a ser a pasta que faz o papel da pasta do usuário.
- `/iniciar-projeto` pergunta as ferramentas do projeto: sempre `AGENTS.md` e `docs/`; `CLAUDE.md` e `.claude/` só com Claude Code; `.agents/` (skills de sessão e gancho) com Antigravity ou Codex.
- Bloqueio de arquivos de senha fora do Claude Code: gancho `templates/projeto-novo/.agents/hooks/bloquear-segredos.ps1` / `.sh`, ligado por `.agents/hooks.json` (Antigravity; vigia todas as ferramentas e usa o caminho completo do script, porque o Antigravity não roda o gancho a partir da pasta do projeto) e `.codex/hooks.json` (Codex; só vale depois de confiado com `/hooks`). Mesma lista do `.claude/settings.json`.

### 🔧 Corrigido (F-16)
- `agentes/CODEX.md` dizia que o Codex não aceita skills nem ganchos; os dois existem (seções novas de comandos e de bloqueio de senhas). `agentes/ANTIGRAVITY.md` ganhou a pasta global de skills, os ganchos e as mesmas seções.
- Modelo de projeto (`templates/projeto-novo/`): textos que só falavam do Claude agora valem para qualquer agente.
- Conferido no uso real (Antigravity IDE e Codex na extensão do VS Code, 01/12/2026): no Antigravity o gancho precisa do caminho completo e vigia todas as ferramentas; no Codex o caminho relativo funciona e o gancho é confiado em Codex Settings → Hooks. O `/iniciar-projeto` pergunta as ferramentas por extenso no chat e recomenda as que o projeto já usa.

### ✨ Alterado (uso real no Projeto Eta: F-10, F-11 e F-12)
- `/escopo`: só vale aprovação escrita no chat depois do resumo em português. O clique na janela em inglês, um "ok" a uma pergunta isolada, o silêncio e o pedido de orientação não aprovam. `Status: aprovado` só com essa aprovação, e trava automática barrando a gravação faz o agente parar e avisar.
- `profiles/CONFORMIDADE.md` v0.7.0: novo status "pendente de objeto" (a triagem diz que o projeto vai ter aquilo, mas o código ainda não existe). A `/adotar` junta esses itens num único "reavaliar quando o código existir".
- `profiles/PERFIS.md` v0.9.0: o fato que sozinho decide o perfil exige "qual dado e onde fica"; a evidência da sessão que contradiz uma resposta vai para a coluna de evidência, com pergunta ao usuário.
- Pacote de comandos 0.4.0; manual e README com as versões novas.

### 🗑️ Removido
- Documentos v1.0 da raiz já substituídos pela v2.0: `REGRAS-DE-TRABALHO.md` (→ `core/PRINCIPIOS.md`), `GOVERNANCA-E-AUTONOMIA.md` (→ `core/AUTONOMIA-E-AUTORIZACOES.md`), `CONTINUIDADE-ENTRE-SESSOES.md` (→ `core/CONTINUIDADE.md`), `MODELO-DE-DECISOES-TECNICAS.md` (→ `core/GESTAO-DE-DECISOES.md`), `SEGURANCA-E-PROTECAO-DE-DADOS.md` (→ `security/`) e `CRITERIOS-DE-QUALIDADE.md` (→ `engineering/`). O conteúdo que só existia na v1.0 foi fundido nos documentos v2.0 antes da remoção.
- PDFs do manual (`manual/*.pdf`): carregavam caminhos locais da máquina de quem os gerou e exigiam reimpressão a cada mudança. Os `.md` são a fonte.

### 🔧 Corrigido
- `core/PRINCIPIOS.md`: cada regra R01–R12 ganhou os exemplos "Não fazer / Fazer" da v1.0.
- `core/AUTONOMIA-E-AUTORIZACOES.md`, `core/CONTINUIDADE.md`, `core/GESTAO-DE-DECISOES.md`, `security/GESTAO-SEGREDOS.md`, `security/LOGS-AUDITORIA.md`, `engineering/ESTRATEGIA-TESTES.md` e `engineering/PRINCIPIOS-CODIGO.md`: recebem os trechos que só existiam na v1.0 (exemplos das cláusulas, formatos de encerramento, local das ADRs, arquivos de segredo, sessões assistidas, casos de borda, loop fechado, dinheiro sem ponto flutuante, preservação de comentários).
- Referências à pasta inexistente `adapters/` apontam agora para `agentes/` (`AGENTS.md`, `core/HIERARQUIA-INSTRUCOES.md`, `CONTRIBUTING.md`, modelo de PR).
- Versões citadas de `profiles/PERFIS.md` (0.8.0) e `profiles/CONFORMIDADE.md` (0.6.0) alinhadas no README e entre os dois documentos; histórico de `PERFIS.md` em ordem.

---

## [2.0.0-alpha.3] - 2026-11-11

### 🏗️ Adicionado (Fase 3: Engenharia e Qualidade de Software)
- **Área `engineering/` Completa (14 documentos especializados de padrões e qualidade):**
  - `engineering/ARQUITETURA-SISTEMAS.md`: Padrões arquiteturais adaptáveis (Monólito Modular, Hexagonal/Ports & Adapters, Clean Architecture, Event-Driven) e governança de transições.
  - `engineering/PRINCIPIOS-CODIGO.md`: SOLID aplicado pragmaticamente, Clean Code, KISS, YAGNI, Boy Scout Rule e prevenção de efeitos colaterais.
  - `engineering/DESIGN-PATTERNS.md`: Padrões GoF criacionais, estruturais e comportamentais aplicados e catálogo de anti-patterns proibidos (God Object, Primitive Obsession, etc.).
  - `engineering/ESTRATEGIA-TESTES.md`: Pirâmide de testes adaptada por risco (R0 a R4), padrão AAA, Testcontainers, eliminação de flaky tests e testes de mutação.
  - `engineering/CODE-REVIEW.md`: Guia de revisão por pares humanos e IA com postura adversarial construtiva, anatomia de PRs de alta qualidade e checklists de inspeção.
  - `engineering/PADROES-BANCO-DADOS.md`: Modelagem OLTP em 3NF, identificadores temporais UUIDv7/ULID, indexação B-Tree com prefixo à esquerda e migrations reversíveis expand-and-contract.
  - `engineering/PADROES-APIS.md`: Design RESTful pragmático, especificação OpenAPI 3.1 como código, respostas de erro RFC 9457 e paginação baseada em cursor.
  - `engineering/GESTAO-DEPENDENCIAS.md`: 6 critérios de admissão de dependências externas, trava de lockfiles, SemVer e poda de código morto/pacotes órfãos.
  - `engineering/PERFORMANCE-OTIMIZACAO.md`: Otimização baseada em evidências/profiling, erradicação de consultas N+1, caching distribuído com jitter e Core Web Vitals.
  - `engineering/ACESSIBILIDADE-UX.md`: Conformidade WCAG 2.2 AA, semântica web nativa, navegação 100% por teclado, alvos de toque e os 4 estados essenciais de UI (Loading, Empty, Error, Success).
  - `engineering/OBSERVABILIDADE-METRICAS.md`: Os 3 pilares (Métricas, Logs, Traces) com OpenTelemetry, os 4 Golden Signals do Google SRE, gestão de SLI/SLO e health checks.
  - `engineering/TRATAMENTO-ERROS.md`: Erros de domínio tipados (`Result/Either` ou exceções de domínio tipadas) vs exceções de infraestrutura, fail-fast, retentativas com jitter, circuit breakers e chaves de idempotência.
  - `engineering/DOCUMENTACAO-TECNICA.md`: Docs-as-Code versionado no Git, visualização arquitetural com Modelo C4 (Níveis 1 a 4), diagramação Mermaid, governança proporcional de ADRs e prevenção de proliferação documental.
  - `engineering/CHECKLIST-ENGENHARIA.md`: Checklist unificado de engenharia com Definição de Conclusão (DoD) categorizada por portões R0 a R4 e protocolo de bloqueio imediato de PRs.

### 🔧 Corrigido e Refinado (Revisão Técnica e Normativa da Fase 3)
- **Harmonização Normativa com `core/` e `security/` e Precisão de Especificações:**
  - `engineering/DOCUMENTACAO-TECNICA.md`: Substituição de link absoluto de máquina local por referência relativa (`../core/GESTAO-DE-DECISOES.md`) e explicitação da proporcionalidade de ADRs (emitidas como `PROPOSTA` pelo agente e homologadas como `APROVADO` pelo proprietário).
  - `engineering/ACESSIBILIDADE-UX.md`: Distinção normativa entre WCAG 2.2 AA (Critério 2.5.8: mínimo $24 \times 24\text{ CSS pixels}$ com exceções oficiais) e WCAG 2.2 AAA (Critério 2.5.5: $44 \times 44\text{ CSS pixels}$ como recomendação ergonômica para controles primários de toque).
  - `engineering/PADROES-APIS.md`: Correção da semântica normativa de não-idempotência de `PATCH`, remoção de marcador órfão e detalhamento dos status de resposta para `POST` (`201`, `200`, `204`, `202`).
  - `engineering/PADROES-BANCO-DADOS.md`: Esclarecimento sobre exposição temporal (timestamp de 48 bits) em `UUIDv7`/`ULID`, obrigatoriedade de autorização no servidor contra BOLA/IDOR (`security/APISEC.md`) e requisito de execução fora de bloco transacional para `CREATE INDEX CONCURRENTLY` no PostgreSQL.
  - `engineering/TRATAMENTO-ERROS.md` e `engineering/CHECKLIST-ENGENHARIA.md`: Eliminação da colisão do identificador `R07` (reservado a Controle de Escopo em `core/PRINCIPIOS.md`), admissão de `Result/Either` e Exceções de Domínio Tipadas com mapeamento determinístico e uso proporcional de *Value Objects* vs schemas tipados.
  - `engineering/GESTAO-DEPENDENCIAS.md`: Harmonização da janela de atenção de manutenção (12 a 24 meses), distinção entre pacotes estáveis/concluídos e pacotes abandonados, e governança de exceções via ADR alinhada a `security/SUPPLY-CHAIN.md`.
  - `engineering/CHECKLIST-ENGENHARIA.md`: Separação explícita entre os portões `R0` (somente leitura) e `R1` (baixo impacto conforme artefato) e vinculação do procedimento de reversão (`R4`) às metas de RTO/RPO de `security/BACKUP-RECOVERY.md`.
  - `engineering/ARQUITETURA-SISTEMAS.md`, `engineering/ESTRATEGIA-TESTES.md`, `engineering/PRINCIPIOS-CODIGO.md`, `engineering/PERFORMANCE-OTIMIZACAO.md`, `engineering/OBSERVABILIDADE-METRICAS.md` e `engineering/CODE-REVIEW.md`: Permissão governada para *Read Models*/*Views*, classificação de metas de cobertura/mutação/SLOs como *baselines* configuráveis, subordinação da *Boy Scout Rule* à regra `R07`/FIFO, contextualização de SSR/SSG vs CSR (Core Web Vitals no p75), correção do sinal de saturação e heurística de 400 linhas em PRs.

---

## [2.0.0-alpha.2] - 2026-11-11

### 🛡️ Adicionado (Fase 2: Segurança Integral e Defesa em Profundidade)
- **Área `security/` Completa (15 documentos especializados de alta densidade técnica):**
  - `security/MODELAGEM-AMEACAS.md`: Metodologia híbrida STRIDE + MITRE ATLAS, decomposição de superfícies de ataque em 4 fronteiras e cálculo DREAD por severidade.
  - `security/PROMPT-INJECTION.md`: Mitigação de ataques diretos e indiretos, sandwich defense, isolamento de delimitadores XML e estrita não-elevação de dados do Nível 7.
  - `security/GESTAO-SEGREDOS.md`: Princípio de Zero Segredos em código, gestão por vaults, variáveis mascaradas, varredura com Gitleaks e playbook de rotação de emergência.
  - `security/CONTROLE-ACESSO-IAM.md`: Princípios de Menor Privilégio e Segregação de Funções, identidades de agentes via service accounts, RBAC macro e ABAC contextual.
  - `security/PRIVACIDADE-LGPD.md`: Conformidade com LGPD e GDPR, classificação quádrupla de dados, proibição de PII real em prompts externos e dados sintéticos por padrão.
  - `security/APPSEC.md`: Mitigação completa do OWASP Top 10 (A01 a A10), sanitização de entrada com allowlists, codificação contextual de saída e headers de proteção HTTP.
  - `security/DBSEC.md`: Prevenção contra SQL Injection via Prepared Statements/ORMs tipados, segregação de roles (`app_user`, `migration_user`), Row-Level Security (RLS) e migrações zero-downtime.
  - `security/APISEC.md`: Mitigação do OWASP API Security Top 10 (API1 a API10), prevenção de BOLA/BOPLA, validação estrita de claims JWT com algorithm pinning e mTLS interno.
  - `security/INFRASEC.md`: Segurança em IaC, endurecimento de contêineres Docker (usuário não-root, imagens mínimas/distroless, rootfs somente leitura) e securityContext Kubernetes.
  - `security/SUPPLY-CHAIN.md`: Defesa contra typosquatting e dependency confusion, versionamento estrito de lockfiles, geração de SBOM (CycloneDX/SPDX) e varredura automatizada de CVEs.
  - `security/CICD-SECURITY.md`: Regras de proteção de branches, runners efêmeros, menor privilégio de tokens de automação, fixação de ações por SHA e portões manuais para produção.
  - `security/LOGS-AUDITORIA.md`: Eventos auditáveis obrigatórios, política de anti-logging para dados sensíveis/segredos, padrão JSON estruturado e retenção imutável centralizada.
  - `security/BACKUP-RECOVERY.md`: A regra 3-2-1 de backups, métricas RTO e RPO por criticidade, proteção contra ransomware com Object Lock/WORM e simulações periódicas de restauração.
  - `security/RESPOSTA-INCIDENTES.md`: Ciclo de vida NIST SP 800-61, classificação de severidade SEV-1 a SEV-4, playbooks de contenção para agentes comprometidos e post-mortem sem culpa.
  - `security/CHECKLIST-SEGURANCA.md`: Checklist unificado de verificação organizado pelos portões de risco operacional R0 a R4 e protocolo de bloqueio imediato para PRs e releases.

---

## [2.0.0-alpha.1] - 2026-11-11

### 🚀 Adicionado (Fase 1: Fundação e Governança Central)
- **Estrutura Modular de 7 Áreas:** Planejamento e introdução das áreas `core/`, `security/`, `engineering/`, `workflows/`, `adapters/`, `profiles/` e `validation/`.
- **Área `core/` Completa (7 documentos fundamentais):**
  - `core/PRINCIPIOS.md`: Princípios universais de conduta de engenharia sênior e regras operacionais.
  - `core/HIERARQUIA-INSTRUCOES.md`: Hierarquia formal decrescente de 8 níveis com fronteiras explícitas de autoridade e isolamento de *tainted inputs* contra prompt injection.
  - `core/GOVERNANCA.md`: Papéis e responsabilidades, ciclo de vida de projetos e controle de proliferação documental.
  - `core/AUTONOMIA-E-AUTORIZACOES.md`: Níveis de autonomia com vedação expressa de autorizações implícitas para ações destrutivas ou externas.
  - `core/CLASSIFICACAO-DE-RISCO.md`: Matriz formal de classificação operacional de riscos de R0 a R4.
  - `core/CONTINUIDADE.md`: Protocolo "Uma Etapa por Sessão", padrão estrito da Nota de Andamento e controle de reservas de sessão.
  - `core/GESTAO-DE-DECISOES.md`: Governança do ciclo de vida de ADRs e padronização dos 5 estados normativos (`APROVADO`, `PROPOSTA`, `HIPÓTESE`, `PENDENTE`, `DEPRECIADO`).
- **Arquivos de Metadados e Governança na Raiz:**
  - `VERSION`: Fixação explícita da versão semântica `2.0.0-alpha.1`.
  - `LICENSE`: Licença formal MIT com concessão consciente de direitos para reutilização, adaptação e distribuição.
  - `SECURITY.md`: Política formal de segurança, reporte responsável de vulnerabilidades e escopo de integridade.
  - `CONTRIBUTING.md`: Diretrizes e fluxo de governança para submissão de propostas de evolução nas regras universais.

### 🔄 Modificado
- `AGENTS.md` (Raiz): Reformulado como constituição central mínima e ultrarrápida (< 8 KB), eliminando duplicações de conteúdo e roteando diretamente para a pasta `core/`.
- `README.md` (Raiz): Reformulado como vitrine institucional e técnica da v2.0, apresentando a visão das 7 áreas modulares sem quebrar a navegação dos arquivos legados mantidos intactos.

### 🛡️ Segurança e Governança
- **Inviolabilidade de Plataforma:** Estabelecido formalmente que nenhum arquivo do repositório pode substituir ou enfraquecer instruções do sistema da ferramenta (System Prompts) ou políticas corporativas do host (Nível 0 e Nível 1).
- **Proteção contra Injeção Indireta:** Dados externos (APIs, webhooks, scraping, issues) são categorizados estritamente como dados passivos não confiáveis (*tainted inputs* - Nível 7).
- **Anti-Autorização Implícita:** A nova governança estabelece que capacidade de análise e teste local não confere autorização automática para publicar, fazer deploy ou alterar recursos externos.

---

## [1.0.0] - 2026-11-11

### 🚀 Lançamento Inicial
- Criação da primeira versão do framework com 41 arquivos de orientação baseados na consolidação de boas práticas de projetos reais (projetos reais do mantenedor).
- Estabelecimento inicial das regras operacionais comuns (R01 a R12).
- Criação dos primeiros procedimentos de trabalho e adaptadores para Claude Code, Antigravity, Gemini CLI e OpenAI Codex.
