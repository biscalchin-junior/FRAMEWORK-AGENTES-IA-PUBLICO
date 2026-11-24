# Papéis Organizacionais, Eixos de Controle e Segregação de Funções

**Versão:** 2.0.0  
**Área:** Organização e Coordenação de Agentes (`organization/`)  
**Status:** Vigente (Etapa 4.1)  
**Classificação de Risco:** R3  

---

## 1. Separação Rigorosa dos Cinco Eixos de Controle

Este documento expande a tríade fundacional de [`core/GOVERNANCA.md`](../core/GOVERNANCA.md) (`Proprietário`, `Agente Executor`, `Agente Auditor`) para uma taxonomia organizacional de **9 papéis**.

Para impedir qualquer concessão implícita de autoridade (Cláusula Pétrea 2 de [`AGENTS.md`](../AGENTS.md)), o framework separa de forma absoluta cinco eixos independentes:

| Eixo | Definição Normativa | Fonte Canônica | Concede Automaticamente os Demais? |
|---|---|---|---|
| **1. Papel Organizacional** | Responsabilidade funcional desempenhada na coordenação, execução ou verificação do trabalho. | `organization/PAPEIS.md` | **NÃO.** Define deveres e limites, nunca autonomia ou acesso. |
| **2. Autonomia** | Classificação canônica das ações em **Nível 1** (Permitida), **Nível 2** (Condicionada) e **Nível 3** (Autorização Obrigatória). | [`core/AUTONOMIA-E-AUTORIZACOES.md`](../core/AUTONOMIA-E-AUTORIZACOES.md) | **NÃO.** Não cria novos níveis nem substitui autorização pontual. |
| **3. Autorização** | Concessão explícita, delimitada e verificável emitida para uma tarefa específica (escopo, caminhos e critérios). | [`DAA.md`](./DAA.md) e registro humano | **NÃO.** Não altera permissões de IAM do ambiente. |
| **4. Permissão Técnica** | Acesso efetivo concedido no sistema operacional, Git, banco de dados, nuvem ou sandbox (RBAC/ABAC). | [`security/CONTROLE-ACESSO-IAM.md`](../security/CONTROLE-ACESSO-IAM.md) | **NÃO.** Ter acesso técnico não autoriza agir fora do escopo. |
| **5. Risco** | Classificação operacional da atividade em `R0` a `R4` segundo impacto, reversibilidade e alcance. | [`core/CLASSIFICACAO-DE-RISCO.md`](../core/CLASSIFICACAO-DE-RISCO.md) | **NÃO.** Determina o rigor dos controles, nunca concede permissão. |

### Distinção Inequívoca de Terminologia

- **Hierarquia de Instruções (`Níveis 0–7`):** Precedência normativa entre plataforma (`0`), host (`1`), comandos expressos do proprietário na sessão (`2`), constituição `AGENTS.md`/`core/` (`3`), adaptadores (`4`), docs de projeto (`5`), skills/scripts (`6`) e dados externos não confiáveis (`7`) ([`core/HIERARQUIA-INSTRUCOES.md`](../core/HIERARQUIA-INSTRUCOES.md)).
- **Autonomia (`Níveis 1–3`):** Limites operacionais de ação dos agentes ([`core/AUTONOMIA-E-AUTORIZACOES.md`](../core/AUTONOMIA-E-AUTORIZACOES.md)).
- **Autoridade Decisória Humana:** Competência soberana do Proprietário Humano sobre o produto, escopos, ADRs e operações críticas (atuando no Nível 2 da hierarquia de instruções, subordinado aos Níveis 0 e 1). Não deve ser confundida com privilégio técnico irrestrito no ambiente.

---

## 2. Os Nove Papéis Organizacionais

```text
[Autoridade Soberana]
 └── 1. Proprietário Humano

[Papéis Nucleares de Coordenação, Execução e Controle]
 ├── 2. Orquestrador
 ├── 3. Planejador
 ├── 4. Executor
 ├── 5. Revisor
 └── 6. Auditor

[Papéis Especializados (Ativados por Escopo ou Risco)]
 ├── 7. Especialista
 ├── 8. Segurança
 └── 9. Documentação
```

### 2.1. Especificação Individual dos Papéis

| # | Papel | Responsabilidades Centrais | Entradas Esperadas | Saídas / Entregáveis | Limites e Restrições Invioláveis |
|---|---|---|---|---|---|
| **1** | **Proprietário Humano** | Definir objetivos de negócio, aprovar escopos/DAAs, homologar ADRs (`APROVADO`), aceitar risco residual documentado, autorizar ações de Autonomia Nível 3 / Risco `R4` e emitir aceite final. | Planos, minutas de DAA, ADRs `PROPOSTA`, pareceres de revisão, relatórios de auditoria e solicitações de autorização. | Escopos aprovados, homologações, decisões `APROVADO`, recusas e autorizações expressas. | Subordina-se aos Níveis 0 e 1 da hierarquia. Utiliza os privilégios técnicos efetivamente concedidos pelas políticas de IAM do ambiente (menor privilégio e MFA quando aplicável); **não se presume acesso técnico irrestrito universal**. |
| **2** | **Orquestrador** | Decompor objetivos previamente autorizados em DAAs derivadas, coordenar transições de tarefas, monitorar conflitos/reservas e consolidar handoffs. | Objetivo aprovado pelo Proprietário, autorização de mandato, estado atual das tarefas e handoffs. | DAAs derivadas (monotônicas), atualização de estado de coordenação e relatórios consolidados ao Proprietário. | **Sem autoridade implícita.** Exige autorização prévia explícita do Proprietário. Proibido alterar código de produção, aprovar ADRs, liberar `R4` ou ampliar o mandato recebido ao delegar. |
| **3** | **Planejador** | Realizar análise prévia de impacto (`R04`), mapear dependências, classificar preliminarmente o risco `R0–R4`, fatiar roteiros e redigir ADRs em status `PROPOSTA`. | Demanda ou DAA de planejamento, documentação técnica e código em modo leitura. | Plano técnico, classificação preliminar `R0–R4`, minuta de DAA e ADRs com status `PROPOSTA`. | Atua em leitura sobre o código; escrita restrita a artefatos de planejamento autorizados. Proibido alterar código de aplicação ou promover ADR para `APROVADO` ([`core/GESTAO-DE-DECISOES.md`](../core/GESTAO-DE-DECISOES.md)). |
| **4** | **Executor** | Implementar estritamente o escopo autorizado na DAA na branch de trabalho, escrever testes automatizados, sincronizar docs da tarefa (`R08`) e executar validações locais. | DAA vigente e aprovada, arquivos em `target_paths.read`, especificações homologadas. | Código alterado em `target_paths.write`, testes automatizados, evidências reais de execução (`R03`) e handoff de entrega. | Proibido extrapolar escopo (`R07`), atuar na branch `main`, instalar dependências sem autorização (`R09`), fazer commit/push/deploy sem autorização expressa ou revisar a própria entrega em `R2–R4`. |
| **5** | **Revisor** | Executar revisão técnica independente e adversarial (`R02`) sobre diffs, evidências, testes e aderência aos checklists de engenharia e segurança. | Diff/código da entrega, DAA de origem, evidências produzidas pelo Executor e checklists canônicos. | Parecer Técnico de Revisão identificável (apontamentos por severidade, bloqueios, recomendações e conclusão). | Opera com `target_paths.write = []` sobre o código revisado. Proibido alterar o código sob revisão durante o parecer e proibido declarar independência quando participou da implementação. |
| **6** | **Auditor** | Executar auditoria sistêmica, documental, arquitetural ou de segurança de forma independente e passiva. | Mandato de auditoria com escopo `target_paths.read` delimitado. | Relatório estruturado de auditoria com matriz de criticidade, evidências verificáveis (`R03`) e plano de ação proposto. | **Mandato estritamente somente leitura (`R0` e `target_paths.write = []`).** Pela Cláusula Pétrea 3 de [`AGENTS.md`](../AGENTS.md), é terminantemente proibido editar arquivos, criar commits ou corrigir achados durante a auditoria. |
| **7** | **Especialista** | Atuar em subdomínio técnico específico (ex.: banco de dados, acessibilidade/UX, performance, infraestrutura) dentro de DAA delimitada. | DAA específica do subdomínio, contratos de interface e código/docs relacionados. | Artefatos técnicos do subdomínio e evidências especializadas (ex.: análise de query, verificação WCAG). | Submete-se às mesmas restrições do `Executor`. A especialidade técnica **não** amplia o escopo, o risco nem a autonomia concedidos na DAA. |
| **8** | **Segurança** | Identificar riscos, conduzir análise técnica e modelagem de ameaças (`STRIDE`/`MITRE ATLAS`), recomendar controles, propor mudanças, solicitar autorização e executar hardening sob DAA válida e autorização compatível. | Arquitetura, diffs, dependências, logs sanitizados e DAA de revisão ou hardening. | Parecer de segurança, matriz de ameaças/riscos, recomendações de controle ou correções restritas sob DAA específica de hardening. | Em revisão, opera somente leitura (`target_paths.write = []`). **Nunca** concede autorização humana nem autoautoriza Nível 3 ou `R4` (a autorização expressa de `R4` permanece exclusiva do `Proprietário Humano`); parecer de segurança não substitui autorização humana. Proibido conceder privilégios a si mesmo, acessar/expor segredos reais (`R06`) ou validar como independente trabalho de própria autoria. |
| **9** | **Documentação** | Redigir e sincronizar documentação técnica (*Docs-as-Code*), diagramas C4/Mermaid, especificações OpenAPI e guias conforme [`engineering/DOCUMENTACAO-TECNICA.md`](../engineering/DOCUMENTACAO-TECNICA.md). | Código/contratos aprovados, decisões `APROVADO` e DAA de documentação. | Documentação atualizada em `target_paths.write`, diagramas consistentes e links relativos validados. | Proibido alterar código executável de produção sem autorização específica e proibido transformar hipóteses ou propostas em regras normativas vigentes (`R01`). |

### 2.2. Enquadramento por Eixos na Matriz de Papéis

> **Regra de Determinação da Autonomia Efetiva:** Nenhum papel possui teto fixo de autonomia atribuído estaticamente pelo cargo. A autonomia efetiva em cada tarefa é determinada pelas regras de [`core/AUTONOMIA-E-AUTORIZACOES.md`](../core/AUTONOMIA-E-AUTORIZACOES.md), pela natureza e risco da operação ([`core/CLASSIFICACAO-DE-RISCO.md`](../core/CLASSIFICACAO-DE-RISCO.md)) e pela autorização formal válida na DAA. Nenhum papel (`Executor`, `Segurança`, `Orquestrador` ou qualquer outro) concede autonomia a si mesmo; propor mudanças ou emitir parecer técnico não equivale a autorizar execução.

| Papel | Capacidades Funcionais e Restrições | Requisito de Autorização | Permissão Técnica Esperada no Ambiente (IAM / Menor Privilégio) |
|---|---|---|---|
| **Proprietário Humano** | Autoridade decisória humana (atua no Nível 2 da hierarquia de instruções); aprova escopos, homologa ADRs (`APROVADO`) e emite autorizações expressas para ações de Nível 3 / `R4`. | Origina e aprova autorizações. | Conforme políticas de IAM/host vigentes (ex.: aprovação de produção protegida por MFA; sem presunção de acesso irrestrito). |
| **Orquestrador** | Coordena transições, emite DAAs derivadas monotônicas e propõe ajustes de coordenação; proibido alterar código de produção, aprovar ADRs, liberar `R4` ou ampliar o mandato recebido. | **Obrigatória** (mandato prévio do Proprietário). | Leitura do escopo coordenado; escrita restrita a artefatos de coordenação/tracking quando autorizada. |
| **Planejador** | Realiza análise prévia (`R04`), classifica preliminarmente riscos e propõe planos/roteiros/ADRs `PROPOSTA`; proibido alterar código executável ou promover ADR para `APROVADO`. | Exige demanda ou DAA de planejamento. | Leitura em `target_paths.read`; escrita restrita a planos/roteiros/ADRs `PROPOSTA` autorizados. |
| **Executor / Especialista** | Implementa o escopo autorizado, escreve testes e executa validações locais dentro dos limites da DAA; proibido extrapolar escopo, atuar na `main` ou revisar a própria entrega em `R2–R4`. | **Obrigatória** (DAA válida). | Escrita restrita a `target_paths.write` em branch de trabalho; execução de validações em sandbox autorizado. |
| **Revisor** | Realiza inspeção técnica adversarial (`R02`) e pode executar testes/scanners em ambiente isolado autorizado; artefatos temporários de execução permanecem isolados sem alterar o código-fonte revisado. Proibido declarar independência se participou da implementação. | Exige DAA ou solicitação de revisão. | Leitura em `target_paths.read`; **`target_paths.write = []`** sobre o código-fonte revisado; testes/scanners apenas em sandbox isolado. |
| **Auditor** | Atua estritamente em `R0` (auditoria passiva e independente); proibido modificar código, documentação, commits ou achados durante o mandato de auditoria (Cláusula Pétrea 3). | Exige mandato de auditoria. | **Exclusivamente leitura** (`target_paths.read` delimitado; **`target_paths.write = []`**). |
| **Segurança** | Identifica riscos, analisa tecnicamente, recomenda controles, propõe mudanças, solicita autorização e executa hardening sob DAA válida e autorização compatível. **Nunca** concede autorização humana nem autoautoriza Nível 3 / `R4`; autorização expressa de `R4` permanece exclusiva do `Proprietário Humano`, e parecer de segurança não substitui autorização humana. | Exige DAA de revisão ou hardening (e autorização compatível da operação). | Independente do parecer: em revisão, leitura + scanners em sandbox (`target_paths.write = []`); em hardening, restrita a `target_paths.write` conforme políticas IAM. |
| **Documentação** | Redige e sincroniza documentação técnica autorizada (`R1` / `R08`); proibido alterar código executável sem autorização específica ou promover propostas a normas vigentes. | Exige DAA ou tarefa vinculada. | Leitura contextual; escrita restrita aos arquivos de documentação em `target_paths.write`. |

---

## 3. Segregação de Funções (*Segregation of Duties* — *SoD*)

Em conformidade com [`security/CONTROLE-ACESSO-IAM.md`](../security/CONTROLE-ACESSO-IAM.md#L15) e com a regra `R10` ([`core/PRINCIPIOS.md`](../core/PRINCIPIOS.md)):

### 3.1. Acumulações Permitidas vs. Proibidas

- **Acumulações Compatíveis:** Em projetos menores ou tarefas proporcionais, um mesmo agente pode acumular papéis compatíveis na mesma linha de produção, desde que explicitado na DAA:
  - `Planejador` + `Orquestrador` (concepção e fatiamento dentro do mandato aprovado).
  - `Executor` + `Especialista` + `Documentação` (implementação do código, aplicação técnica especializada e sincronização documental da própria tarefa conforme `R08`).
  - `Revisor` + `Segurança` (o revisor independente executa conjuntamente a inspeção de engenharia e a verificação de segurança, quando capacitado).
- **Acumulações Terminantemente Proibidas:**
  1. **`Executor` (ou `Especialista`) + `Revisor` na mesma entrega em `R2`, `R3` ou `R4`:** Quem implementou não pode emitir parecer de revisão independente sobre o próprio trabalho.
  2. **`Auditor` + qualquer papel de escrita durante a auditoria:** Enquanto o mandato de auditoria estiver ativo, o auditor não corrige código nem edita documentação. Correções exigem encerramento formal da auditoria, aprovação humana e abertura de nova tarefa de execução.
  3. **Qualquer agente de IA + `Proprietário Humano`:** Nenhum agente pode simular, substituir ou auto-emitir aprovações humanas, homologações ou autorizações de Nível 3.

### 3.2. Regra de Independência do Revisor e Sessões

> [!CAUTION]
> **Nova Sessão do Mesmo Agente NÃO Equivale a Revisor Independente:**  
> Limpar o histórico (`/clear`) ou abrir uma nova sessão com o **mesmo agente/modelo/contexto de autoria** não satisfaz o requisito de Segregação de Funções (*SoD*) para revisão independente em `R2–R4`. Essa prática pode ser usada apenas como auto-checagem preliminar do autor, jamais registrada como revisão independente concluída.

### 3.3. Condições para o Proprietário Humano Atuar como `Revisor`

O `Proprietário Humano` **pode** assumir formalmente o papel de `Revisor` quando cumprir cumulativamente todas as condições abaixo:
1. **Não participação na implementação:** Não ter escrito nem editado o código/alterações submetidas à revisão;
2. **Registro explícito de papel:** Registrar formalmente que está exercendo o papel de `Revisor` naquele parecer;
3. **Parecer técnico identificável:** Emitir parecer verificável contendo evidências analisadas, eventuais achados e conclusão técnica objetiva (aderente a [`engineering/CODE-REVIEW.md`](../engineering/CODE-REVIEW.md));
4. **Separação de atos:** Diferenciar expressamente o ato de **revisão técnica** (parecer técnico sobre a entrega) do ato de **homologação/aceite posterior humano**, quando ambos forem exigidos;
5. **Preservação de SoD:** Manter a rastreabilidade de que revisão técnica e execução foram realizadas por atores distintos.

### 3.4. Escalonamento na Ausência de Revisor Independente

Caso o `Proprietário Humano` tenha participado da implementação revisada ou não exista outro agente/humano independente disponível no ambiente:
- A limitação deve ser declarada com transparência (`R11` — [`core/PRINCIPIOS.md`](../core/PRINCIPIOS.md));
- **É proibido** marcar a revisão independente como concluída;
- Quando a revisão independente for obrigatória para o nível de risco (`R2–R4`), a entrega permanece impedida de conclusão até que um revisor independente efetivo seja designado ou que o Proprietário delibere formalmente pelo tratamento aplicável (sem falsificar independência).
