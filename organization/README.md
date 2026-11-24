# Organização e Coordenação de Agentes de IA (`organization/`)

**Versão:** 2.0.0  
**Área:** Organização e Coordenação de Agentes (`organization/`)  
**Status:** Norma Organizacional em Construção (Etapa 4.1 Vigente)  
**Classificação de Risco:** R3  

---

## 1. Finalidade do Módulo

O módulo `organization/` estabelece o **modelo organizacional universal** para que um ou múltiplos agentes de inteligência artificial atuem de forma coordenada, rastreável e segura em projetos de engenharia de software sob supervisão humana.

Sua função é definir os **contratos organizacionais** que respondem:
- **Quem** pode atuar e com qual responsabilidade funcional ([`PAPEIS.md`](./PAPEIS.md));
- **Como** uma atividade é formalmente delegada e delimitada sem ampliação de autoridade ([`DAA.md`](./DAA.md));
- **Como** as tarefas evoluem de estado, são transferidas entre agentes, respeitam orçamentos, passam por portões de qualidade e operam em diferentes níveis de maturidade e ferramentas (estados e handoff em minuta `PROPOSTA` na Etapa 4.2; os demais documentos, planejados para as etapas subsequentes da Fase 4).

> [!IMPORTANT]
> **Natureza Exclusivamente Documental e Normativa:**  
> Na etapa atual, este módulo contém **exclusivamente especificações normativas em Markdown**. Não existem neste repositório schemas executáveis (JSON/YAML), motores de fluxo de trabalho, scripts validadores ou mecanismos automatizados de controle de autorização.

---

## 2. Posicionamento Normativo e Relações com Outros Módulos

Em conformidade com [`AGENTS.md`](../AGENTS.md) e [`core/HIERARQUIA-INSTRUCOES.md`](../core/HIERARQUIA-INSTRUCOES.md):

1. **Fontes Normativas Superiores e Subordinação ao Nível 3:** [`AGENTS.md`](../AGENTS.md) e [`core/`](../core/) são as fontes normativas superiores e universais do repositório (Nível 3). O módulo `organization/` constitui uma camada de documentação normativa de organização e coordenação **subordinada ao Nível 3** (além de integralmente subordinada aos Níveis 0, 1 e 2). Seu conteúdo **não pode** alterar a hierarquia normativa, os níveis de autonomia, a matriz de risco `R0–R4` ou as 6 Cláusulas Pétreas; sua função é exclusivamente orientar papéis, delegações e processos organizacionais dentro dos limites estabelecidos por `core/`.
2. **Integração com Segurança ([`security/`](../security/)):** Os papéis, delegações e futuros portões organizacionais consomem diretamente as políticas de menor privilégio e RBAC/ABAC ([`security/CONTROLE-ACESSO-IAM.md`](../security/CONTROLE-ACESSO-IAM.md)), proteção contra dados externos não confiáveis ([`security/PROMPT-INJECTION.md`](../security/PROMPT-INJECTION.md)) e trilha de auditoria ([`security/LOGS-AUDITORIA.md`](../security/LOGS-AUDITORIA.md)).
3. **Integração com Engenharia ([`engineering/`](../engineering/)):** A coordenação organizacional aciona por referência os critérios técnicos de revisão ([`engineering/CODE-REVIEW.md`](../engineering/CODE-REVIEW.md)), testes ([`engineering/ESTRATEGIA-TESTES.md`](../engineering/ESTRATEGIA-TESTES.md)) e definição de pronto ([`engineering/CHECKLIST-ENGENHARIA.md`](../engineering/CHECKLIST-ENGENHARIA.md)), sem duplicar listas técnicas.
4. **Independência de Pendências Legadas:** Documentos legados v1.0 envolvidos em divergências conhecidas (`AUD-04` e `AUD-11`) não constituem fonte normativa para este módulo.

### Fronteiras com Módulos Planejados (Ainda Não Implementados)

| Módulo Futuro | Relação com `organization/` (Visão Planejada) |
|---|---|
| `workflows/` *(Planejado)* | Encadeará sequências operacionais passo a passo utilizando os papéis, DAAs, estados e portões definidos em `organization/`. |
| `profiles/` *(Planejado)* | Instanciará parâmetros específicos de domínio e stack tecnológica sobre as estruturas de personas, orçamento e maturidade. |
| `adapters/` *(Planejado)* | Traduzirá os requisitos universais de compatibilidade para ferramentas e runtimes concretos (Claude Code, Antigravity, Gemini CLI, Codex, etc.). |
| `validation/` *(Planejado)* | Formalizará em schemas e verificações automatizadas os contratos especificados em prosa estruturada neste módulo. |

---

## 3. Escopo e Limites de Responsabilidade

| Dentro do Escopo de `organization/` | Fora do Escopo de `organization/` |
|---|---|
| Taxonomia de papéis, limites e Segregação de Funções (*SoD*) | Redefinição de `R01–R12`, `R0–R4` ou Níveis de Autonomia `1–3` ([`core/`](../core/)) |
| Contrato de Delegação e Autorização de Atividades (DAA) | Controles técnicos de AppSec, DBSec, APIsec ou IAM ([`security/`](../security/)) |
| Contratos organizacionais de estados e handoff *(minuta `PROPOSTA`, Etapa 4.2)*, orçamento e gates *(etapas futuras)* | Padrões de código, SQL, APIs REST ou pirâmide de testes ([`engineering/`](../engineering/)) |
| Modelo conceitual de personas, maturidade e compatibilidade *(etapas futuras)* | Roteiros operacionais (`workflows/`), perfis (`profiles/`), adaptadores (`adapters/`) e schemas (`validation/`) |

---

## 4. Estrutura Documental da Fase 4

A arquitetura aprovada para o módulo `organization/` prevê dez documentos modulares. Os três primeiros estão vigentes (Etapa 4.1); os dois documentos da **Etapa 4.2** existem como minutas em `PROPOSTA`, aguardando deliberação do Proprietário Humano:

| Documento | Finalidade | Estado Atual |
|---|---|---|
| [`README.md`](./README.md) | Apresentação do módulo, fronteiras normativas e roteamento seletivo | **Implementado (Etapa 4.1)** |
| [`PAPEIS.md`](./PAPEIS.md) | Taxonomia dos 9 papéis, 5 eixos de controle e Segregação de Funções (*SoD*) | **Implementado (Etapa 4.1)** |
| [`DAA.md`](./DAA.md) | Contrato de 14 campos de Delegação e Autorização de Atividades e monotonicidade | **Implementado (Etapa 4.1)**; Seções 5, 5.3 (item 6) e 5.4 emendadas na Etapa 4.2 (versão 2.1.0), por deliberação do Proprietário Humano de 2026-11-13 |
| [`MAQUINA-DE-ESTADOS.md`](./MAQUINA-DE-ESTADOS.md) | Ciclo de vida de tarefas (11 estados), transições e registro de bloqueios | **Minuta em `PROPOSTA` (Etapa 4.2 — não vigente), estacionada fora do perfil Completo desde 23/11/2026** |
| [`HANDOFF.md`](./HANDOFF.md) | Protocolos H1/H2 de transferência entre agentes e controle de concorrência | **Minuta em `PROPOSTA` (Etapa 4.2 — não vigente), estacionada fora do perfil Completo desde 23/11/2026** |
| `BUDGET.md` | Governança configurável de tokens, tool calls, iterações e tiers recomendatórios | **Planejado (Etapa 4.3 — não criado)** |
| `QUALITY-GATES.md` | Orquestração dos portões G0–G3 proporcionais ao risco R0–R4 | **Planejado (Etapa 4.3 — não criado)** |
| `PERSONAS.md` | Modelo descritivo de personas em 7 dimensões e limites frente à autoridade | **Planejado (Etapa 4.4 — não criado)** |
| `MATURIDADE.md` | Escala progressiva verificável M1–M5 subordinada ao risco | **Planejado (Etapa 4.4 — não criado)** |
| `COMPATIBILIDADE.md` | Capacidades por papel (fundamentais, opcionais, substituíveis e impeditivas) | **Planejado (Etapa 4.4 — não criado)** |

---

## 5. Roteamento Seletivo de Leitura (Etapas 4.1 e 4.2)

Em conformidade com a regra `R12` ([`core/PRINCIPIOS.md`](../core/PRINCIPIOS.md)):
- Para definir quem pode executar, revisar, auditar ou aprovar uma tarefa e verificar incompatibilidades de acumulação: leia [`PAPEIS.md`](./PAPEIS.md).
- Para estruturar, validar ou interpretar uma delegação de tarefa, seus caminhos de leitura/escrita e limites de subdelegação: leia [`DAA.md`](./DAA.md).
- Para consultar a proposta de estados, transições, invariantes e concorrência de tarefas (minuta não vigente): leia [`MAQUINA-DE-ESTADOS.md`](./MAQUINA-DE-ESTADOS.md).
- Para consultar a proposta de transferência de responsabilidade e contexto entre agentes ou sessões (H1/H2, minuta não vigente): leia [`HANDOFF.md`](./HANDOFF.md).
