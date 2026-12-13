# FRAMEWORK-AGENTES-IA — Governança e Coordenação de Agentes de Inteligência Artificial

> **Versão:** [`2.0.0-alpha.3`](./VERSION) | **Licença:** [MIT](./LICENSE)  
> **Constituição Central:** [`AGENTS.md`](./AGENTS.md) | **Histórico de Versões:** [`CHANGELOG.md`](./CHANGELOG.md)  
> **Comece aqui (português simples):** [`Instalar`](./INSTALAR.md) · [`Como usar`](./manual/COMO-USAR.md) · [`Os comandos`](./manual/COMANDOS.md) · [`Como funciona`](./manual/COMO-FUNCIONA.md) · [`Contribuir`](./CONTRIBUTING.md)

---

## Comece por aqui: como usar o framework num projeto

Você não precisa ler este repositório inteiro para usar o framework. Os **comandos** guiam o caminho, e o manual explica cada um em linguagem simples:

- **[`INSTALAR.md`](./INSTALAR.md):** como instalar os 7 comandos no seu computador (Windows, Mac ou Linux), em uns 5 minutos. **Comece por aqui.**
- **[`manual/COMO-USAR.md`](./manual/COMO-USAR.md)**: o que o framework é, em que ordem rodar os comandos e o que fazer quando algo dá errado. Leva uns 10 minutos.
- **[`manual/COMANDOS.md`](./manual/COMANDOS.md)**: uma ficha por comando (para que serve, quando usar, o que faz, o que nunca faz, se escreve arquivos).
- **[`manual/COMO-FUNCIONA.md`](./manual/COMO-FUNCIONA.md)**: a ideia por trás do framework e os processos (perfis, fila, escopo, risco, conformidade, quem decide o quê).
- **[`CONTRIBUTING.md`](./CONTRIBUTING.md):** quer adaptar ou propor uma melhoria? Faça um fork e envie um Pull Request.

**Os 7 comandos, na ordem em que costumam ser usados** (os dois últimos valem a qualquer momento):

| Comando | Em uma frase | Escreve arquivos? |
|---|---|---|
| `/iniciar-projeto` | Monta a base de orientações num projeto que ainda não tem nenhuma. | Sim, vários |
| `/triagem` | Recomenda o perfil do framework (Enxuto, Padrão ou Completo). A decisão é sua. | Só o registro, com aceite |
| `/conformidade` | Mede quanto o projeto já cumpre do perfil escolhido. Só olha e relata. | Só o relatório, com aceite |
| `/adotar` | Transforma as lacunas em tarefas na fila do projeto. | Só a fila, com aceite |
| `/escopo` | Fecha o que será feito antes de começar qualquer trabalho. | Só o escopo, depois da sua aprovação |
| `/conectores` | Desliga o que o projeto liga e não usa (conectores, pacotes, habilidades) e religa se precisar. | Só a configuração local, depois da sua aprovação |
| `/tokens` | Aponta onde o projeto gasta token sem necessidade (no Codex e no Antigravity, ainda não testado). | Só o relatório, com aceite |

**Caminho mais curto:**

- **Projeto novo:** `/iniciar-projeto` → `/triagem` → `/escopo` a cada ideia.
- **Projeto que já existe e já tem `CLAUDE.md` e `AGENTS.md`:** `/triagem` → `/conformidade` (em conversa nova) → `/adotar` (em outra conversa nova) → `/escopo` a cada tarefa → nova `/conformidade` para confirmar que a lacuna fechou.

> [!NOTE]
> Os comandos são recentes, "v0, não calibrados", e testados em poucos projetos. Eles ficam na pasta [`skills/`](./skills/) e o instalador os coloca no seu Claude Code, Google Antigravity e/ou OpenAI Codex (veja o [INSTALAR](./INSTALAR.md)).

Quem prefere o caminho manual, por prompts copiados, pode usar o [`INICIO-RAPIDO.md`](./INICIO-RAPIDO.md) (base v1.0).

---

## 1. Apresentação do Projeto

O **FRAMEWORK-AGENTES-IA** é uma iniciativa voltada à construção de uma **infraestrutura universal de governança, orientação e coordenação de agentes de inteligência artificial** aplicados à engenharia e ao desenvolvimento de software.

O projeto parte de uma premissa clara sobre o papel da IA em engenharia:

- **Não é apenas uma coleção de prompts:** trata-se de uma arquitetura documental e normativa estruturada para reger o ciclo de vida de desenvolvimento assistido por IA.
- **Não é exclusivo de um fornecedor ou modelo:** foi concebido para operar de forma agnóstica às ferramentas e modelos de linguagem disponíveis no mercado.
- **Base comum de engenharia e governança:** estabelece princípios técnicos, hierarquia de autoridade, matriz de riscos, responsabilidades e processos padronizados.
- **Trabalho individual ou coordenado com limites claros:** pretende permitir que diferentes agentes atuem de forma isolada ou colaborativa em um mesmo projeto, respeitando fronteiras estritas de autonomia, segurança, qualidade e supervisão humana.

O repositório não contém código executável de uma aplicação final (como um frontend ou backend de produto), mas sim o conjunto de normas, padrões de engenharia, políticas de segurança, modelos e diretrizes operacionais que orientam agentes de IA ao atuarem sobre projetos de software reais.

---

## 2. O Problema que Queremos Resolver

O uso de múltiplos agentes de IA no desenvolvimento de software — ou mesmo de um único agente em múltiplas sessões sem governança estruturada — introduz riscos operacionais, arquiteturais e de segurança significativos:

- **Alterações fora do escopo autorizado:** agentes que modificam módulos adjacentes, refatoram arquivos não solicitados ou expandem tarefas por conta própria.
- **Arquiteturas conflitantes:** diferentes sessões ou agentes adotando padrões incompatíveis de camadas, tratamento de erros ou comunicação entre módulos.
- **Mudanças em regras de negócio sem aprovação:** decisões críticas de domínio alteradas silenciosamente durante correções técnicas.
- **Execução sem classificação de riscos:** operações sensíveis (como autenticação, cobrança ou infraestrutura) tratadas com o mesmo rigor superficial de ajustes cosméticos.
- **Alterações inseguras em bancos de dados:** migrações destrutivas sem estratégia de recuperação, ausência de parametrização de consultas ou exposição de dados sensíveis.
- **Dependências desnecessárias:** introdução indiscriminada de bibliotecas externas sem avaliação de segurança, licença, manutenção ou impacto na cadeia de suprimentos (*supply chain*).
- **Ausência de testes e evidências:** declarações de tarefa concluída sem comprovação empírica, sem cobertura de cenários críticos ou sem validação de regressão.
- **Conflitos entre agentes concorrentes:** sobreposição de edições, retrabalho e falta de protocolos claros de passagem de bastão (*handoff*).
- **Perda de decisões técnicas entre sessões:** esquecimento do contexto arquitetural após o encerramento da janela de contexto, levando à reversão acidental de escolhas já homologadas.
- **Falta de rastreabilidade:** dificuldade de auditar o que foi alterado, por qual motivo, sob qual autorização e com quais garantias de qualidade.

O desafio central da engenharia assistida por IA **não é apenas gerar código rapidamente, mas controlar, orientar, validar e coordenar o trabalho dos agentes** com disciplina de engenharia de software.

---

## 3. Nossa Proposta

O **FRAMEWORK-AGENTES-IA** estabelece uma camada comum de governança que estrutura a atuação de agentes de IA em onze dimensões complementares:

1. **Princípios e hierarquia de instruções:** definição de 12 regras fundamentais de conduta ([`core/PRINCIPIOS.md`](./core/PRINCIPIOS.md)) e de uma ordem estrita de precedência normativa em 8 níveis ([`core/HIERARQUIA-INSTRUCOES.md`](./core/HIERARQUIA-INSTRUCOES.md)).
2. **Responsabilidades e limites de autonomia:** separação clara entre diagnóstico, implementação local e ações externas ou destrutivas ([`core/AUTONOMIA-E-AUTORIZACOES.md`](./core/AUTONOMIA-E-AUTORIZACOES.md)).
3. **Classificação de riscos:** categorização prévia de toda tarefa em níveis de risco operacional de `R0` a `R4` ([`core/CLASSIFICACAO-DE-RISCO.md`](./core/CLASSIFICACAO-DE-RISCO.md)).
4. **Autorizações expressas:** vedação absoluta de autorizações implícitas para publicação, deploy, exclusão de dados ou mudanças de escopo.
5. **Engenharia e arquitetura:** padrões formais para arquitetura de sistemas, código limpo, APIs, bancos de dados, resiliência, performance e observabilidade ([`engineering/`](./engineering/)).
6. **Segurança e proteção de dados:** defesa em profundidade cobrindo modelagem de ameaças, *prompt injection*, gestão de segredos, IAM, LGPD/GDPR, AppSec, APIs, bancos e infraestrutura ([`security/`](./security/)).
7. **Planejamento e execução:** disciplina de execução controlada em etapas atômicas e verificáveis.
8. **Comunicação e transferência de tarefas:** padronização de registros de continuidade e estruturação futura de *handoffs* entre agentes.
9. **Revisão independente:** postura adversarial construtiva para validação de código e documentação antes da homologação ([`engineering/CODE-REVIEW.md`](./engineering/CODE-REVIEW.md)).
10. **Critérios de qualidade:** checklists objetivos de Definição de Conclusão (*Definition of Done*) proporcionais ao risco ([`security/CHECKLIST-SEGURANCA.md`](./security/CHECKLIST-SEGURANCA.md) e [`engineering/CHECKLIST-ENGENHARIA.md`](./engineering/CHECKLIST-ENGENHARIA.md)).
11. **Registro de decisões e continuidade:** ciclo de vida formal de ADRs ([`core/GESTAO-DE-DECISOES.md`](./core/GESTAO-DE-DECISOES.md)) e preservação de contexto entre sessões ([`core/CONTINUIDADE.md`](./core/CONTINUIDADE.md)).

> [!IMPORTANT]
> **Subordinação Humana e Respeito às Plataformas:**  
> O framework **não substitui o julgamento humano, a responsabilidade técnica do proprietário do projeto nem as políticas e guardrails nativos de segurança das plataformas de IA**. Na hierarquia normativa do framework (Níveis 0 a 7), as instruções de sistema da plataforma (Nível 0), as políticas corporativas/host (Nível 1) e as decisões expressas do proprietário humano (Nível 2) possuem precedência inviolável sobre qualquer documento do repositório.

---

## 4. Arquitetura Modular

A arquitetura da versão 2.0 do framework organiza-se em oito módulos especializados. No estágio atual (`2.0.0-alpha.3`), três módulos normativos da v2.0 já estão integralmente documentados no repositório, enquanto os demais compõem a arquitetura planejada para as próximas fases (convivendo com os artefatos fundacionais da v1.0):

| Módulo | Responsabilidade | Estado Atual no Repositório |
| :--- | :--- | :--- |
| [`core/`](./core/) | Princípios, hierarquia de instruções, governança, autonomia, riscos e continuidade. | **Implementado (v2.0 — Fase 1):** 7 documentos normativos ativos. |
| [`security/`](./security/) | Segurança, proteção de dados, permissões e defesa em profundidade. | **Implementado (v2.0 — Fase 2):** 15 documentos normativos ativos. |
| [`engineering/`](./engineering/) | Arquitetura, padrões de código, APIs, bancos de dados, testes e qualidade. | **Implementado (v2.0 — Fase 3):** 14 documentos normativos ativos. |
| `workflows/` | Processos operacionais e fluxos de execução. | **Planejado na arquitetura v2.0** *(procedimentos v1.0 ativos em [`procedimentos/`](./procedimentos/))*. |
| `adapters/` | Adaptação às ferramentas, plataformas e agentes de IA. | **Planejado na arquitetura v2.0** *(adaptadores v1.0 ativos em [`agentes/`](./agentes/))*. |
| [`profiles/`](./profiles/) | Perfis de adoção do framework e medição de conformidade. | **Em construção (v0, não calibrada):** [`profiles/PERFIS.md`](./profiles/PERFIS.md) v0.10.0 define os 3 perfis (Enxuto, Padrão, Completo) e a tabela de fatos da triagem (skill `/triagem`); [`profiles/CONFORMIDADE.md`](./profiles/CONFORMIDADE.md) v0.8.0 traz o checklist de conformidade por perfil (skill `/conformidade`, só leitura) e, na Seção 7.1, o agrupamento das lacunas em itens de fila (skill `/adotar`, que só escreve a fila do projeto, com aceite). Como usar: [`manual/`](./manual/). |
| `validation/` | Schemas e mecanismos de validação e conformidade. | **Planejado na arquitetura v2.0.** |
| [`organization/`](./organization/) | Papéis, delegação, comunicação, handoffs, orçamento e maturidade operacional. | **Parcial:** [`PAPEIS.md`](./organization/PAPEIS.md) e [`DAA.md`](./organization/DAA.md) são vigentes (perfil Completo). [`MAQUINA-DE-ESTADOS.md`](./organization/MAQUINA-DE-ESTADOS.md) e [`HANDOFF.md`](./organization/HANDOFF.md) são minutas `PROPOSTA`, **estacionadas fora do perfil Completo** desde 23/11/2026. O restante segue planejado *(modelo organizacional UAEO)*. |

### Relação entre os Módulos da Arquitetura v2.0

```mermaid
flowchart TD
    AGENTS["AGENTS.md (Constituicao Central e Roteador)"]

    subgraph IMPLEMENTADOS["Modulos v2.0 Implementados"]
        CORE["core/ (Governanca, Autonomia e Risco)"]
        SEC["security/ (Defesa em Profundidade)"]
        ENG["engineering/ (Arquitetura e Qualidade)"]
    end

    subgraph PLANEJADOS["Modulos v2.0 Planejados ou em Construcao"]
        ORG["organization/ (Papeis, Delegacao e Handoffs)"]
        WF["workflows/ (Fluxos Operacionais)"]
        PROF["profiles/ (Perfis e Limites)"]
        ADAPT["adapters/ (Adaptacao por Ferramenta)"]
        VAL["validation/ (Schemas e Conformidade)"]
    end

    AGENTS --> CORE
    AGENTS --> SEC
    AGENTS --> ENG
    CORE --> SEC
    CORE --> ENG
    CORE -.-> ORG
    ORG -.-> WF
    ORG -.-> PROF
    CORE -.-> ADAPT
    SEC -.-> VAL
    ENG -.-> VAL
```

### Carregamento Progressivo de Instruções

Para preservar a janela de contexto, reduzir custos de tokens e evitar diluição de atenção do modelo, o framework adota o **carregamento progressivo de instruções** (roteamento seletivo de contexto definido em [`AGENTS.md`](./AGENTS.md)):

- O agente inicia a leitura pela constituição central enxuta ([`AGENTS.md`](./AGENTS.md)) e pelo núcleo aplicável.
- Apenas as diretrizes pertinentes à natureza da tarefa atual (por exemplo, [`engineering/PADROES-APIS.md`](./engineering/PADROES-APIS.md) e [`security/APISEC.md`](./security/APISEC.md) ao projetar um endpoint, ou [`engineering/PADROES-BANCO-DADOS.md`](./engineering/PADROES-BANCO-DADOS.md) e [`security/DBSEC.md`](./security/DBSEC.md) ao escrever uma migration) são carregadas sob demanda.

---

## 5. Funcionamento Operacional

Para ilustrar como o framework pretende coordenar atividades complexas quando todos os seus módulos estiverem integrados, considere o seguinte cenário prático: **o desenvolvimento de uma integração bancária para liquidação de cobranças em um sistema financeiro**.

> **Nota de transparência:** O fluxo abaixo descreve o **funcionamento operacional pretendido pela arquitetura completa do framework**, combinando os controles normativos já vigentes (`core/`, `security/` e `engineering/`) com os mecanismos de coordenação, perfis e fluxos planejados (`organization/`, `workflows/`, `profiles/` e `validation/`).

### Etapas do Fluxo Operacional Pretendido

1. **Solicitação e definição do objetivo:** o responsável humano define o escopo da integração bancária, os requisitos de negócio e os critérios de aceitação.
2. **Análise e planejamento:** o agente analisa o impacto sistêmico, consulta as diretrizes de arquitetura e segurança e elabora um plano técnico (incluindo proposta de ADR se houver decisão estrutural).
3. **Classificação de risco:** a tarefa é classificada segundo [`core/CLASSIFICACAO-DE-RISCO.md`](./core/CLASSIFICACAO-DE-RISCO.md) como risco elevado (`R3` ou `R4`, por envolver transações financeiras, credenciais externas e dados sensíveis), determinando os controles obrigatórios.
4. **Distribuição das tarefas:** dentro do modelo organizacional planejado (`organization/`), as responsabilidades são delimitadas (modelagem de persistência, implementação do cliente de integração com idempotência e resiliência, proteção de segredos e especificação de testes).
5. **Execução controlada:** a implementação ocorre estritamente dentro do escopo autorizado, seguindo padrões de idempotência distribuída, reconciliação e tratamento de timeout ([`engineering/TRATAMENTO-ERROS.md`](./engineering/TRATAMENTO-ERROS.md)), segurança de APIs ([`security/APISEC.md`](./security/APISEC.md)) e gestão de segredos ([`security/GESTAO-SEGREDOS.md`](./security/GESTAO-SEGREDOS.md)).
6. **Testes e validações:** execução da suíte automatizada proporcional ao risco (`R3`/`R4`), contemplando testes unitários, integração, cenários de falha de rede/timeout e verificação dos checklists de engenharia e segurança.
7. **Revisão independente:** um agente em papel de revisor independente (ou auditoria dedicada em modo somente leitura) confronta a entrega contra os requisitos normativos, sem ter participado da escrita do código.
8. **Aprovação e entrega:** o relatório consolidado com evidências empíricas e eventuais ressalvas é apresentado ao proprietário humano, a quem cabe exclusivamente autorizar o commit, merge ou deploy.

```mermaid
flowchart LR
    A["1. Solicitacao e Objetivo"] --> B["2. Analise e Planejamento"]
    B --> C["3. Classificacao de Risco (R0-R4)"]
    C --> D["4. Distribuicao de Tarefas"]
    D --> E["5. Execucao Controlada"]
    E --> F["6. Testes e Validacoes"]
    F --> G["7. Revisao Independente"]
    G --> H["8. Aprovacao Humana e Entrega"]
```

---

## 6. Aplicação em Diferentes Projetos

O **FRAMEWORK-AGENTES-IA** foi projetado para servir como base governante reutilizável em múltiplos produtos de software de domínios distintos. Exemplos de possíveis aplicações incluem:

- **Sistema de Gestão Financeira (exemplo):** aplicação rigorosa dos controles de risco `R3`/`R4`, idempotência em transações financeiras, reconciliação de operações externas, trilhas de auditoria imutáveis e proteção estrita de dados financeiros.
- **Plataforma Imobiliária (exemplo):** governança de arquitetura modular, modelagem relacional e geoespacial consistente, conformidade com LGPD no tratamento de dados cadastrais de clientes e corretores, e padrões de APIs e UX acessível.
- **Pesquisa e Comparação de Produtos (exemplo):** diretrizes de resiliência na comunicação com fontes externas, isolamento rigoroso de conteúdos externos não confiáveis (*tainted inputs* — Nível 7 contra *prompt injection* indireto), otimização de consultas e estratégias de caching.

Cada projeto preserva suas particularidades de negócio, stack tecnológica e cronograma próprio, mas pode compartilhar a mesma base de governança, segurança, qualidade de engenharia e coordenação de agentes. *(Os projetos citados acima ilustram cenários reais de aplicação pretendida pelo proprietário e não implicam que já estejam integrados automaticamente a todos os módulos v2.0 deste repositório.)*

---

## 7. Independência de Fornecedor

O framework é construído sobre padrões abertos em Markdown versionado no Git (*Docs-as-Code*), mantendo independência de fornecedor (*vendor-agnostic*) para orientar diferentes ambientes e agentes de IA, tais como:

- **Claude Code**
- **Google Antigravity**
- **Gemini** (Gemini CLI e ambientes integrados)
- **ChatGPT / OpenAI Codex**
- **Outros agentes compatíveis** (como Cursor, GitHub Copilot e ferramentas baseadas em MCP ou arquivos `AGENTS.md`)

A estratégia de compatibilidade apoia-se em duas camadas:
1. **Núcleo Normativo Único ([`AGENTS.md`](./AGENTS.md), [`core/`](./core/), [`security/`](./security/) e [`engineering/`](./engineering/)):** concentra todas as regras de governança, segurança e qualidade, evitando que regras críticas fiquem duplicadas ou divergentes entre ferramentas.
2. **Camada de Adaptação:** os adaptadores (atualmente disponíveis em sua versão inicial v1.0 na pasta [`agentes/`](./agentes/) e planejados para reestruturação no módulo `adapters/` da v2.0) têm a função de traduzir as diretrizes comuns para as convenções de cada plataforma, respeitando suas capacidades, formatos de instrução e limitações técnicas, sem jamais contrariar a constituição central.

---

## 8. Benefícios Esperados

A adoção estruturada do framework visa proporcionar ganhos tangíveis organizados em três pilares:

### Reutilização
- **Compartilhar regras e processos:** uma única base normativa aplicável a múltiplos repositórios e produtos.
- **Evitar reconstrução de padrões em cada projeto:** elimina a necessidade de redigir do zero políticas de segurança, testes, arquitetura e commits a cada novo sistema.
- **Reduzir duplicidade:** centraliza a evolução das boas práticas em um repositório versionado e auditável.

### Confiabilidade
- **Reduzir alterações não autorizadas:** trava de escopo (`R07`) e vedação de autorização implícita impedem ações destrutivas ou fora do objetivo.
- **Melhorar consistência arquitetural:** decisões estruturais seguem padrões documentados e exigem registro formal via ADR.
- **Fortalecer segurança e qualidade:** segurança *by design* e engenharia de qualidade deixam de ser opcionais e passam a integrar a definição de pronto.
- **Exigir evidências proporcionais ao risco:** nenhuma tarefa é dada como concluída sem verificação compatível com sua criticidade (`R0` a `R4`).

### Coordenação
- **Colaboração entre agentes:** base conceitual para que agentes especialistas atuem de forma complementar sem colidir.
- **Distribuição de responsabilidades:** separação clara entre quem planeja, quem executa e quem audita.
- **Controle de dependências:** gestão rigorosa tanto de dependências de código quanto de pré-requisitos entre etapas de trabalho.
- **Handoffs padronizados:** continuidade estruturada entre sessões e transferência limpa de contexto técnico.
- **Revisão independente:** validação imparcial orientada por checklists normativos antes da aprovação humana.

---

## 9. Estágio Atual do Projeto

O desenvolvimento do **FRAMEWORK-AGENTES-IA** é conduzido de forma incremental e auditada. Na versão atual ([`2.0.0-alpha.3`](./VERSION)), o estado real do repositório divide-se nas seguintes frentes:

1. **Base Normativa v2.0 (Implementada e Ativa):**
   - **Constituição Central ([`AGENTS.md`](./AGENTS.md)):** precedência normativa de 8 níveis, cláusulas pétreas de autonomia e roteamento seletivo de contexto.
   - **Núcleo de Governança ([`core/`](./core/) — Fase 1 concluída):** 7 documentos cobrindo princípios (`R01`–`R12`), hierarquia de instruções, governança, autonomia/autorizações, classificação de risco (`R0`–`R4`), continuidade entre sessões e gestão de decisões (ADRs).
   - **Segurança e Defesa em Profundidade ([`security/`](./security/) — Fase 2 concluída):** 15 documentos cobrindo modelagem de ameaças (STRIDE/MITRE ATLAS), *prompt injection*, segredos, IAM, LGPD/GDPR, AppSec, DBSec, APISec, InfraSec, Supply Chain, CI/CD, logs de auditoria, backup/recovery, resposta a incidentes e checklist de segurança.
   - **Engenharia e Qualidade de Software ([`engineering/`](./engineering/) — Fase 3 concluída):** 14 documentos cobrindo arquitetura de sistemas, princípios de código, design patterns, estratégia de testes, code review, banco de dados, APIs, gestão de dependências, performance, acessibilidade/UX, observabilidade, tratamento de erros/idempotência, documentação técnica e checklist de engenharia.
2. **Base Fundacional v1.0 em Convivência (Implementada e Ativa):**
   - Guias rápidos, documentos v1.0 ainda sem equivalente na v2.0 (economia de tokens, Git, auditoria e documentação), procedimentos operacionais em [`procedimentos/`](./procedimentos/), orientações por agente em [`agentes/`](./agentes/), templates em [`modelos/`](./modelos/), prompts utilitários em [`prompts/`](./prompts/) e catálogos iniciais em [`catalogo/`](./catalogo/).
3. **Perfis de Adoção e Manual do Usuário (Em construção, v0 não calibrada):**
   - Três perfis de adoção ([`profiles/PERFIS.md`](./profiles/PERFIS.md)), os comandos `/triagem`, `/conformidade` e `/adotar` (pilotados em projetos reais) e o manual do usuário em [`manual/`](./manual/). A v1 fecha quando 2 ou 3 projetos adotarem o perfil por algumas semanas sem exigir documento novo.
4. **Padronização Operacional e Organizacional v2.0 (Planejada):**
   - Implementação dos demais módulos: `organization/` (orçamento e maturidade operacional — especificação UAEO; papéis e delegação já vigentes), `adapters/` e `workflows/`.
5. **Validação Executável v2.0 (Planejada):**
   - Construção do módulo `validation/` com schemas formais e verificações automatizadas de conformidade estrutural do framework.
6. **Coordenação Efetiva e Evolução Contínua (Visão Arquitetural em Evolução):**
   - Mecanismos práticos de distribuição, acompanhamento e validação de tarefas multi-agente em projetos reais, retroalimentados por auditorias independentes e versionamento semântico ([`CHANGELOG.md`](./CHANGELOG.md)).

---

## 10. Visão de Longo Prazo

A visão de longo prazo do **FRAMEWORK-AGENTES-IA** é consolidar-se como uma **infraestrutura reutilizável de governança e organização para o desenvolvimento de software com múltiplos agentes de IA**.

O objetivo final é permitir que o responsável humano defina objetivos estratégicos, regras de negócio e limites operacionais, enquanto uma organização coordenada de agentes possa **planejar, executar, colaborar, revisar independentemente e apresentar resultados verificáveis** — operando sempre dentro de fronteiras transparentes de autonomia, segurança, custo e qualidade de engenharia.

---

## 11. Mapa de Navegação do Repositório

### Constituição e Núcleo de Governança (`core/` — Fase 1 v2.0 Ativa)
- [`AGENTS.md`](./AGENTS.md): Constituição Central e roteador seletivo de contexto.
- [`core/PRINCIPIOS.md`](./core/PRINCIPIOS.md): Princípios de engenharia sênior e regras universais `R01` a `R12`.
- [`core/HIERARQUIA-INSTRUCOES.md`](./core/HIERARQUIA-INSTRUCOES.md): Os 8 níveis de precedência normativa e fronteiras de autoridade.
- [`core/GOVERNANCA.md`](./core/GOVERNANCA.md): Papéis, ciclo de vida e controle de escopo.
- [`core/AUTONOMIA-E-AUTORIZACOES.md`](./core/AUTONOMIA-E-AUTORIZACOES.md): Níveis de autonomia e vedação de autorização implícita.
- [`core/CLASSIFICACAO-DE-RISCO.md`](./core/CLASSIFICACAO-DE-RISCO.md): Matriz de riscos operacionais `R0` a `R4`.
- [`core/CONTINUIDADE.md`](./core/CONTINUIDADE.md): Protocolo "Uma Etapa por Sessão" e Nota de Andamento.
- [`core/GESTAO-DE-DECISOES.md`](./core/GESTAO-DE-DECISOES.md): Estados normativos e ciclo de vida de ADRs.

### Módulo de Segurança e Defesa em Profundidade (`security/` — Fase 2 v2.0 Ativa)
- [`security/MODELAGEM-AMEACAS.md`](./security/MODELAGEM-AMEACAS.md): Metodologia STRIDE + MITRE ATLAS e cálculo DREAD.
- [`security/PROMPT-INJECTION.md`](./security/PROMPT-INJECTION.md): Proteção contra ataques diretos/indiretos e isolamento de Nível 7.
- [`security/GESTAO-SEGREDOS.md`](./security/GESTAO-SEGREDOS.md): Política Zero-Hardcoding, vaults e resposta a vazamentos.
- [`security/CONTROLE-ACESSO-IAM.md`](./security/CONTROLE-ACESSO-IAM.md): Menor privilégio, segregação de funções, RBAC e ABAC.
- [`security/PRIVACIDADE-LGPD.md`](./security/PRIVACIDADE-LGPD.md): Conformidade LGPD/GDPR e dados sintéticos por padrão.
- [`security/APPSEC.md`](./security/APPSEC.md): Segurança de aplicações, mitigação OWASP Top 10 e headers HTTP.
- [`security/DBSEC.md`](./security/DBSEC.md): Consultas parametrizadas, Row-Level Security (RLS) e migrações seguras.
- [`security/APISEC.md`](./security/APISEC.md): OWASP API Security Top 10, proteção contra BOLA/BOPLA e validação JWT.
- [`security/INFRASEC.md`](./security/INFRASEC.md): Endurecimento de contêineres Docker, segurança em Kubernetes e VPC.
- [`security/SUPPLY-CHAIN.md`](./security/SUPPLY-CHAIN.md): Gestão de dependências, lockfiles, SBOM e varredura de CVEs.
- [`security/CICD-SECURITY.md`](./security/CICD-SECURITY.md): Proteção de branches, menor privilégio de tokens e portões de deploy.
- [`security/LOGS-AUDITORIA.md`](./security/LOGS-AUDITORIA.md): Eventos auditáveis, logs JSON estruturados e anti-logging de segredos.
- [`security/BACKUP-RECOVERY.md`](./security/BACKUP-RECOVERY.md): Regra 3-2-1, metas de RTO/RPO e proteção contra ransomware.
- [`security/RESPOSTA-INCIDENTES.md`](./security/RESPOSTA-INCIDENTES.md): Ciclo NIST SP 800-61, níveis SEV-1 a SEV-4 e playbooks.
- [`security/CHECKLIST-SEGURANCA.md`](./security/CHECKLIST-SEGURANCA.md): Checklist consolidado por portões de risco `R0` a `R4`.

### Módulo de Engenharia e Qualidade de Software (`engineering/` — Fase 3 v2.0 Ativa)
- [`engineering/ARQUITETURA-SISTEMAS.md`](./engineering/ARQUITETURA-SISTEMAS.md): Padrões arquiteturais adaptáveis (Monólito Modular, Hexagonal, Clean, Event-Driven).
- [`engineering/PRINCIPIOS-CODIGO.md`](./engineering/PRINCIPIOS-CODIGO.md): Princípios SOLID, Clean Code, DRY, KISS, YAGNI e Boy Scout Rule subordinada ao escopo.
- [`engineering/DESIGN-PATTERNS.md`](./engineering/DESIGN-PATTERNS.md): Padrões GoF criacionais, estruturais, comportamentais e catálogo de anti-patterns.
- [`engineering/ESTRATEGIA-TESTES.md`](./engineering/ESTRATEGIA-TESTES.md): Pirâmide de testes contextualizada, matriz por risco `R0` a `R4`, AAA, Testcontainers e mutação.
- [`engineering/CODE-REVIEW.md`](./engineering/CODE-REVIEW.md): Guia de revisão por pares humanos e IA, anatomia de PRs e checklists.
- [`engineering/PADROES-BANCO-DADOS.md`](./engineering/PADROES-BANCO-DADOS.md): Modelagem OLTP 3NF contextualizada, UUIDv7/ULID, integridade referencial e governança de migrations.
- [`engineering/PADROES-APIS.md`](./engineering/PADROES-APIS.md): Design RESTful pragmático, semântica HTTP, OpenAPI 3.1, erros RFC 9457 e paginação por cursor.
- [`engineering/GESTAO-DEPENDENCIAS.md`](./engineering/GESTAO-DEPENDENCIAS.md): Critérios de admissão de bibliotecas, SemVer, travas de lockfile e poda de código morto.
- [`engineering/PERFORMANCE-OTIMIZACAO.md`](./engineering/PERFORMANCE-OTIMIZACAO.md): Profiling antes de otimizar, erradicação de N+1, caching com jitter e Core Web Vitals.
- [`engineering/ACESSIBILIDADE-UX.md`](./engineering/ACESSIBILIDADE-UX.md): WCAG 2.2 AA, semântica HTML, operabilidade por teclado, contraste e os 4 estados essenciais de UI.
- [`engineering/OBSERVABILIDADE-METRICAS.md`](./engineering/OBSERVABILIDADE-METRICAS.md): Métricas, logs e traces com OpenTelemetry, 4 Golden Signals e SLI/SLO.
- [`engineering/TRATAMENTO-ERROS.md`](./engineering/TRATAMENTO-ERROS.md): Erros de domínio tipados, fail-fast, backoff com jitter, circuit breakers e idempotência local e distribuída.
- [`engineering/DOCUMENTACAO-TECNICA.md`](./engineering/DOCUMENTACAO-TECNICA.md): Docs-as-Code no Git, Modelo C4, diagramas Mermaid e governança proporcional de ADRs.
- [`engineering/CHECKLIST-ENGENHARIA.md`](./engineering/CHECKLIST-ENGENHARIA.md): Checklist com Definição de Conclusão (DoD) por risco `R0` a `R4` e bloqueios imediatos.

### Metadados, Governança do Repositório e Origem
- [`VERSION`](./VERSION): Versão semântica oficial (`2.0.0-alpha.3`).
- [`LICENSE`](./LICENSE): Licença MIT formal.
- [`CHANGELOG.md`](./CHANGELOG.md): Registro histórico detalhado das versões.
- [`SECURITY.md`](./SECURITY.md): Política de segurança e reporte responsável.
- [`CONTRIBUTING.md`](./CONTRIBUTING.md): Guia formal para submissão de melhorias.

### Manual do Usuário (em português simples)
- [`manual/COMO-USAR.md`](./manual/COMO-USAR.md): em que ordem usar os comandos, para projeto novo e para projeto existente.
- [`manual/COMANDOS.md`](./manual/COMANDOS.md): uma ficha por comando (`/iniciar-projeto`, `/triagem`, `/conformidade`, `/adotar`, `/escopo`, `/conectores`, `/tokens`).
- [`manual/COMO-FUNCIONA.md`](./manual/COMO-FUNCIONA.md): a ideia e os processos do framework.
- [`INSTALAR.md`](./INSTALAR.md): instalação dos comandos; scripts [`instalar.ps1`](./instalar.ps1) (Windows) e [`instalar.sh`](./instalar.sh) (Mac/Linux).
- [`skills/`](./skills/): o código-fonte dos 7 comandos. [`templates/projeto-novo/`](./templates/projeto-novo/): o modelo usado pelo `/iniciar-projeto`.

### Perfis de Adoção (`profiles/`)
- [`profiles/PERFIS.md`](./profiles/PERFIS.md): os 3 perfis (Enxuto, Padrão, Completo) e a tabela de fatos da triagem.
- [`profiles/CONFORMIDADE.md`](./profiles/CONFORMIDADE.md): checklist de conformidade por perfil e agrupamento das lacunas em itens de fila.

### Documentos e Guias da Base v1.0 em Convivência
Enquanto os módulos restantes da v2.0 são implementados de forma incremental, os artefatos da v1.0 abaixo, ainda sem equivalente na v2.0, permanecem vigentes para consulta e operação:
- Guia de Início Rápido: [`INICIO-RAPIDO.md`](./INICIO-RAPIDO.md)
- Política de Economia de Tokens v1.0: [`ECONOMIA-DE-TOKENS.md`](./ECONOMIA-DE-TOKENS.md)
- Git e Controle de Versão v1.0: [`GIT-E-CONTROLE-DE-VERSAO.md`](./GIT-E-CONTROLE-DE-VERSAO.md)
- Modelo de Auditoria v1.0: [`MODELO-DE-AUDITORIA.md`](./MODELO-DE-AUDITORIA.md)
- Modelo de Documentação v1.0: [`MODELO-DE-DOCUMENTACAO.md`](./MODELO-DE-DOCUMENTACAO.md)
- Adaptadores v1.0: Pasta [`agentes/`](./agentes/) ([`CLAUDE.md`](./agentes/CLAUDE.md), [`ANTIGRAVITY.md`](./agentes/ANTIGRAVITY.md), [`GEMINI.md`](./agentes/GEMINI.md), [`CODEX.md`](./agentes/CODEX.md), [`OUTROS-AGENTES.md`](./agentes/OUTROS-AGENTES.md))
- Procedimentos Operacionais v1.0: Pasta [`procedimentos/`](./procedimentos/)
- Modelos e Templates v1.0: Pasta [`modelos/`](./modelos/)
- Prompts Utilitários v1.0: Pasta [`prompts/`](./prompts/)
- Catálogo de Referência v1.0: Pasta [`catalogo/`](./catalogo/)

---

> [!CAUTION]
> **Princípio da Vedação de Autorização Implícita (Diretriz de Segurança B):**  
> **A governança jamais autoriza ações por si mesma.** O agente de IA possui autonomia para inspecionar, diagnosticar e executar verificações locais seguras dentro do escopo autorizado. Entretanto, nenhuma norma deste repositório pode ser invocada como justificativa para publicar código (`git push`), realizar merges em branches protegidas, disparar deploys ou executar alterações destrutivas em bancos de dados sem autorização expressa, específica e por escrito do proprietário humano.
