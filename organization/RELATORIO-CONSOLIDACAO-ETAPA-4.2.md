# Relatório de Consolidação — Etapa 4.2 (Máquina de Estados e Handoff)

> [!IMPORTANT]
> **Documento informativo, sem autoridade normativa.** Este relatório registra o estado da Etapa 4.2 em 2026-11-13, tomando os arquivos atuais como fonte de verdade. Não cria regras, não toma decisões, não homologa propostas e não altera nenhum documento do módulo `organization/`. Em caso de divergência, prevalecem os documentos referenciados (e, entre eles, o texto vigente da DAA e o `PAPEIS.md`). Dado que não pôde ser confirmado nos arquivos ou no histórico disponível está marcado como **não verificado**.

| Item | Valor |
|---|---|
| Repositório / branch | `FRAMEWORK-AGENTES-IA` / `feat/phase-4-organization` |
| Commit de referência (HEAD) | `be6d6c5`, sobre `e19de08`, `a295b08`, `e31c87f`, `0e24376` e `0be78cb`; os cinco commits novos foram autorizados pelo Proprietário e enviados à branch no GitHub. Este relatório foi commitado no commit seguinte, a pedido do Proprietário ("manda tudo para github") |
| Data | 2026-11-13 (atualizado após as correções AN-B1-01 a AN-B1-05, o registro da `PEND-07` e da `PEND-08` as deliberações do Proprietário sobre `PEND-01` a `PEND-08` e N-16, a emenda da `DAA.md` e a aplicação da `PEND-05` (A2)) |
| Autor do relatório | Agente de IA que redigiu e corrigiu os documentos da Etapa 4.2 (**não independente**; ver Seção 5) |
| Escopo | `README.md`, `PAPEIS.md`, `DAA.md`, `MAQUINA-DE-ESTADOS.md`, `HANDOFF.md` |

---

## 1. Estado dos documentos

Os commits `0e24376`, `e31c87f`, `a295b08`, `e19de08` e `be6d6c5` (autorizados pelo Proprietário) contêm `DAA.md`, `README.md`, `MAQUINA-DE-ESTADOS.md` e `HANDOFF.md` e foram enviados (push) à branch `feat/phase-4-organization`. Este relatório foi commitado no commit seguinte, a pedido do Proprietário ("manda tudo para github"), embora antes ele tivesse decidido deixá-lo fora. Nada foi mesclado na `main`, etiquetado ou implantado, e a área de preparação (`git add`) está vazia.

| Documento | Situação no Git | Status declarado | Texto vigente × proposta | Tamanho (linhas / bytes) | SHA-256 (16 primeiros) |
|---|---|---|---|---|---|
| `PAPEIS.md` | Inalterado; idêntico a `0be78cb` | Vigente (Etapa 4.1) | Integralmente vigente. Não foi modificado em nenhuma rodada da 4.2 | 117 / 17177 | `cd4948689e3172bd` |
| `DAA.md` | Commitado em `0e24376` (+18 / −16 contra `0be78cb`); ajustes editoriais (rótulo, remissão qualificada, histórico) em `e31c87f` | Vigente (Etapa 4.1; Seções 5 e 5.4 emendadas na Etapa 4.2; versão 2.1.0) | Texto vigente da 4.1 preservado, exceto as Seções 5 e 5.4 (e o item 6 da Seção 5.3), emendadas em 2026-11-13 por deliberação e autorização expressa do Proprietário (item 2-A, complemento da expiração, propagação às derivadas). Não restam blocos de redação proposta na DAA | 227 / 31872 | `e29166372e3a8c49` |
| `README.md` | Commitado em `0e24376` (+6 / −4 contra `0be78cb`); rótulos em `e31c87f` | "Norma Organizacional em Construção (Etapa 4.1 Vigente)" | Registra os dois documentos novos como minutas em `PROPOSTA` e a DAA como emendada na Etapa 4.2 (Seções 5 e 5.4); inclui dois atalhos de leitura. Não foi atualizado para refletir homologação, porque não houve | 81 / 7884 | `21990cffc82adbe5` |
| `MAQUINA-DE-ESTADOS.md` | Commitado em `0e24376` e atualizado em `e31c87f`, `a295b08`, `e19de08` e `be6d6c5` | `PROPOSTA` — Etapa 4.2, não vigente até homologação | Integralmente proposta. Contém 15 propostas (`PD-01` a `PD-15`) e 8 pendências de deliberação (`PEND-01` a `PEND-08`) | 1508 / 262283 | `1e228f0b8c663626` |
| `HANDOFF.md` | Commitado em `0e24376` e atualizado em `e31c87f`, `a295b08`, `e19de08` e `be6d6c5` | `PROPOSTA` — Etapa 4.2, não vigente até homologação | Integralmente proposta. Contém 7 propostas (`PH-01` a `PH-07`) | 922 / 129234 | `5cb65ae7f68bebc7` |

Observações:

- **DAA emendada.** A `DAA.md` (versão 2.1.0) foi emendada em 2026-11-13, por deliberação e autorização expressa do Proprietário (`PEND-01` (A) e `PEND-02` (A)): o item 2-A e o complemento da expiração (Seção 5), o ajuste da Seção 5.3, item 6, e a Seção 5.4 passaram a texto vigente. **Não restam blocos de redação proposta na DAA.** A emenda não passou por G2 independente (Seção 6).
- **Hierarquia.** Enquanto estiverem em `PROPOSTA`, os dois documentos novos não têm força normativa (`core/GESTAO-DE-DECISOES.md`); consomem regras vigentes por referência (DAA Seções 1 a 5.4, `PAPEIS.md`, `AGENTS.md`, `core/`, `security/`, `engineering/`).
- **Propostas em `PROPOSTA`: 22**, sendo **15 propostas `PD`** (`PD-01` a `PD-15`, em `MAQUINA-DE-ESTADOS.md`) e **7 propostas `PH`** (`PH-01` a `PH-07`, em `HANDOFF.md`). Nenhuma foi homologada.
- **Pendências de deliberação: 11** (`PEND-01` a `PEND-11`). **Todas foram deliberadas e aplicadas em 2026-11-13**: pelo Proprietário, `PEND-01` a `PEND-09` (alternativa (A), exceto `PEND-05`: (A) com a B1 e (A2)); e, **pelo executor por delegação expressa do Proprietário ("resolve aí", 2026-11-13)**, `PEND-10` (A) e `PEND-11` (registro (A) com `versao` +1; renovação (B)). N-16 também foi decidida. Deliberar uma pendência não homologa nenhuma proposta, e a aplicação não passou por G2 independente.
- **G2 por subagente realizada quatro vezes (Seções 2.6 a 2.9).** O Proprietário **reconheceu**, em 2026-11-13, os subagentes de modelo distinto como G2 independente (`PAPEIS.md`, 3.2). A quarta rodada (formal, sobre `a295b08`) deu **APROVADO COM RESSALVAS** para `MAQUINA-DE-ESTADOS.md`, `HANDOFF.md` e `DAA.md`, e APROVADO para `README.md` (0 P1, 0 P2, 5 P3); os 5 P3 foram corrigidos em `e19de08`. **Nada foi homologado.**
- **Os arquivos acima não incluem este relatório**, que é um arquivo novo, informativo e não referenciado pelo `README.md`. O relatório também não registra o próprio SHA-256, pois ele muda a cada edição.
- Os hashes completos, tamanhos e datas constam na Seção 4.4.

---

## 2. Achados corrigidos

"Corrigido" significa **ajuste documental feito e validado pelos verificadores automatizados da Seção 4**. **Não significa homologação**: nenhuma correção foi aprovada pelo Proprietário Humano, e a revisão independente (G2) da Etapa 4.2 **ainda não foi realizada** (Seção 5).

### 2.1. Rodadas de correção F-01 a F-17

| ID | Tema | Onde foi tratado | Proposta relacionada |
|---|---|---|---|
| F-01 | Auditor registrando expiração; competência de registro e somente leitura | ME 8.1, 8.2 (`T-16`), 9.1; INV-24; HO 6.3, 7, 9.8 | `PD-12` |
| F-02 | Escrita durante `BLOQUEADA` (saneamento) | ME 4.1, 6.1, 7.8, 11.5; INV-23 | `PD-09` |
| F-03 | DAA e propagação às derivadas | ME 8.2 (`T-17`), 11.4, 12.3; DAA (Seções 5 e 5.4, emendadas e vigentes na versão 2.1.0) | `PD-10` |
| F-04 | Bloqueio em estados preparatórios e de revisão | ME 7.2, 7.4, 7.6, 7.8, 8.2 (`T-13`), 11.6 | `PD-08` |
| F-05 | Concorrência no envio de handoff (reserva atômica) | ME 6.2, C-13, INV-26; HO 14.1 | `PH-06` |
| F-06 | Cobertura de testes por transição | ME 18.3, 18.4 | — |
| F-07 | Precisão da expiração | ME 4.1, P-03, 12.6, 15; INV-25 | `PD-11` |
| F-08 | Validade sem horário e fuso | ME 8.2 (`T-07` (a)), 12.6 (EXP-02); INV-28 | `PD-11` |
| F-09 | `PD-08` e definição de bloqueio | ME 6.2, 7.8, 8.2 (`T-13`), 11.6; DAA (item 2-A, vigente na versão 2.1.0) | `PD-08` |
| F-10 | Autoridade de aceite | ME 8.2 e 8.3 (`T-10`), 9.1, 9.3; INV-29 | `PD-07` |
| F-11 | Expiração de derivadas | ME 12.3, 12.7; DAA (blocos propostos) | `PD-10` |
| F-12 | Propagação restritiva imediata | ME 11.7, 14.1; INV-27; HO V-05, RA-06 | `PD-13` |
| F-13 | Circularidade do encerramento (`T-10` × `T-17`) | ME 12.3.1, 12.3.2; INV-31, INV-32 | `PD-14` |
| F-14 | Entrega de relatório do Auditor sem handoff | ME 7.5, 7.6, 8.1, 9.1; HO 2, 4, 5, 6.4, 9.11, 13.4; INV-33 | `PH-07` |
| F-15 | Propagação de bloqueio, `PD-08`, cenários A e B | ME 7.1 a 7.8, 8.1, 11.3, 11.4.1, 11.6; INV-30 | `PD-15` |
| F-16 | Concorrência entre `EV-17` e ato progressivo | ME 13 (C-11); TC-ME-100 | — |
| F-17 | Remetente formal do `RETORNO_CORRECAO` | HO 6.3, 7, 9.5, 9.8, 16.2; TC-HO-39 | — |

Origem das identificações: F-01 a F-15 constam em `MAQUINA-DE-ESTADOS.md`, Seção 19.5. F-16 e F-17 foram enunciados pelo Proprietário nas solicitações de correção da sessão; o relatório completo da revisão que os originou **não está nos arquivos nem no histórico a que este relatório teve acesso (não verificado)**.

**F-16 e F-17 — alcance da situação "corrigido".** Os apontamentos recebidos foram corrigidos documentalmente (F-16: `MAQUINA-DE-ESTADOS.md`, C-11 e TC-ME-100; F-17: `HANDOFF.md`, Seções 6.3, 7, 9.5, 9.8 e 16.2 e TC-HO-39) e passaram pelas verificações automatizadas da Seção 4. Contudo, **o parecer original da revisão externa não está disponível** para confirmar que cada apontamento foi atendido nos termos em que foi formulado nem para confirmar o **encerramento integral** dessa revisão. Até que o parecer seja apresentado e confrontado com as correções, F-16 e F-17 devem ser tratados como "corrigidos documentalmente, encerramento não confirmado".

### 2.2. Revisão interna da quarta rodada (N-01 a N-16)

Revisão feita pelo próprio executor (não independente). Os itens N-01 a N-15 foram corrigidos; N-16 é observação sem correção.

| ID | Sev. | Tema | Situação |
|---|---|---|---|
| N-01 | P2 | VA-07 barrava relatório de segurança que descreve ataque (HO 13.4) | Corrigido |
| N-02 | P3 | Troca de sessão do Auditor sem H1 (ME C-08; HO 6.4) | Caminho existente documentado; questão mais ampla na `PEND-05` |
| N-03 | P2 | Admissão de `EV-17`/`EV-23` × PB-04/PB-11; RR-3 podia prender impedimento | Corrigido |
| N-04 | P2 | Exceção de não afetação (`PD-06`) × PB-01, PR-02, INV-03, INV-27 e DAA 5.2 item 2 | Exceção suspensa por falha segura; decisão na `PEND-06` |
| N-05 | P3 | EP-10 podia travar a conclusão da propagação; EP-03 | Corrigido |
| N-06 | P3 | Código `TRANSICAO_NAO_PERMITIDA` × notas da grade 8.4 | Corrigido |
| N-07 | P3 | Qualificadores de cenário nas fichas e na RR-4 | Corrigido |
| N-08 | P3 | ME 9.1: linha de `EV-16` ausente; célula `REPROVAR` | Corrigido |
| N-09 | P3 | Autoridade e rito do `EV-23`; INV-18 | Corrigido |
| N-10 | P3 | Estado registrado × estado efetivo (ME 6.3 e Seção 10) | Corrigido |
| N-11 | P3 | `EV-17` sem exceção de auditoria | Corrigido |
| N-12 | P3 | Efeitos da falha de VA-01 a VA-06; segredo exposto | Corrigido |
| N-13 | P3 | C-13 não citava `EV-17` | Corrigido |
| N-14 | P3 | "Apenas consumida" e "aderente ao vigente" exageravam a aderência | Corrigido |
| N-15 | P3 | Evidências `EV-1`/`EV-2` confundíveis com eventos `EV-01` etc. | Corrigido: prefixo `EVD-` nas evidências do HANDOFF; identificadores de eventos inalterados |
| N-16 | Observação | Só o delegador registra o recebimento do relatório de auditoria | **Sem correção**; é decisão humana (Seção 3) |

### 2.3. Análise interna posterior (AN-01 a AN-04)

Análise somente leitura feita pelo executor sob autorização expressa do Proprietário, declarada como **não** vinda da revisão independente. Os quatro itens foram corrigidos em rodadas separadas.

| ID | Sev. | Problema | Correção | Onde |
|---|---|---|---|---|
| AN-01 | P2 | A vedação de ato progressivo com impedimento aberto não tinha exceções, contrariando `T-12` (RR-3), `T-14` e o saneamento da 11.5 | A vedação vale para atos progressivos **comuns**; ressalvam-se somente `T-12`, `T-14` e saneamento e operações de ambiente em `BLOQUEADA`, sem outra exceção | ME 4.1, 6.2, 11.3 (RR-3), 11.4.1 (PB-07), 11.7, 13 (C-11), 15 |
| AN-02 | P3 | C-11 proibia qualquer escrita após `EV-17` ou `BLOQUEAR`, contrariando 11.5 e INV-23 | Passou a proibir a **escrita de execução**, preservando o saneamento e as operações de ambiente; TC-ME-100 ajustado | ME 13 (C-11); TC-ME-100 |
| AN-03 | P3 | Nenhuma validação verificava a competência do remetente (Seção 6.3) | Nova validação **V-17**, com `CONFLITO_DE_COMPETENCIA`; TC-HO-39 fundamentado nela | HO 6.3, 10.1, 10.3, 11.1, 13.1, 16.2, 18 |
| AN-04 | P2 | O aceite de H2 não verificava impedimentos abertos | Nova validação **V-18** (`IMPEDIMENTO_ABERTO`), reverificada na efetivação atômica (RA-06) e tratada na concorrência com `EV-17` (RA-07); TC-HO-40 e TC-HO-41 | HO 10.1, 10.3, 11.1, 13.1, 14.1 (RA-06), 15, 16.1, 18 |

Interpretação adotada no AN-04 (a confirmar pelo Proprietário): "impedimentos abertos na cadeia de origem" foi aplicado como o `impedimentos_abertos` da própria tarefa (que inclui o impedimento por origem registrado na derivada) mais a verificação já existente da cadeia de origem (V-05, `ORIGEM_INATIVA`). Não foi criada restrição nova para derivadas quando a origem tem impedimento próprio sem estar bloqueada.

### 2.4. Revisão pontual da B1 (AN-B1-01 a AN-B1-05)

**Natureza.** A alternativa **B1** da primeira questão da `PEND-05` (o `Auditor` comunica eventos de forma estruturada; o registro permanece com o delegador, que não perde nem ganha competência) foi implementada por autorização do Proprietário **apenas para essa alteração específica**; a `PEND-05` foi deliberada depois (primeira questão: (A) com a B1; segunda questão: (A2)) e aplicada (Seção 2.5). Os achados AN-B1-01 a AN-B1-05 foram identificados e corrigidos pelo **agente executor, por autochecagem**: **não constituem revisão independente**. O registro original dos achados está somente na transcrição da sessão (resposta do próprio executor); não há parecer de revisor externo sobre eles.

A conclusão abaixo é **documental**: ajuste feito e validado pelos verificadores da Seção 4, sem homologação.

| ID | Sev. | Tema | Onde foi tratado | Situação |
|---|---|---|---|---|
| AN-B1-01 | P2 | O `ocorrido_em` declarado pelo `Auditor` não determina validade, ordem, precedência, efeito restritivo nem propagação; limite superior mantido, sem limite inferior (fato descoberto tardiamente é admitido); o instante do conhecimento verificável é o `recebida_em`, preenchido pelo delegador com a fonte de tempo | HO 9.11.1 (linha `ocorrido_em`, campo `recebida_em`, itens 2, 6 e 9); ME 8.1; TC-ME-103; TC-HO-46 | Corrigido documentalmente; refinado em mais de uma rodada |
| AN-B1-02 | P3 | Na `CONSTATACAO`, o `Auditor` não figura como `solicitante`; consta em `evidencias` e como quem constatou (EXP-07) | HO 9.11.1, item 1; ME 8.1, passo 3; TC-ME-61 | Corrigido documentalmente |
| AN-B1-03 | P3 | `CONSTATACAO` cobre vencimento (`EV-15`) e encerramento da origem (`EV-16`); regra do `ocorrido_em` de cada um; efeito automático de `EV-16` ancorado na `EP-05` | HO 9.11.1 (tabela, item 8), AU-02, Seção 7; ME 8.1, 9.1 (nota 2); TC-ME-61 (variante `EV-16`) | Corrigido documentalmente |
| AN-B1-04 | P3 | `REGISTRAR`: a solicitação não cria tarefa; a nova tarefa só existe com o `EV-01` do ator competente, com `origem_ref` que não é o mandato de auditoria; correções seguem `PAPEIS.md` 3.1, item 2 | HO 9.11.1, item 8; TC-HO-45 | Corrigido documentalmente |
| AN-B1-05 | P3 | Lacunas de teste | TC-ME-61, TC-ME-103, TC-ME-104; TC-HO-45, TC-HO-46 | Corrigido documentalmente |

Elementos da B1 (já constantes dos documentos): comunicação estruturada com oito tipos (`INICIO`, `RETOMADA`, `IMPEDIMENTO`, `EVIDENCIA`, `CONCLUSAO`, `SOLICITACAO`, `CONSTATACAO`, `NOVA_SESSAO`; o oitavo veio da (A2)), campo `evento_solicitado` e tabela de correspondência com a coluna do `Auditor` da matriz 9.1 (HO 9.11.1); fluxo de comunicação e registro (ME 8.1; 9.1, nota 2); testes `TC-ME-101` a `TC-ME-108` e `TC-HO-42` a `TC-HO-47`. A matriz 9.1 e a INV-24 não foram alteradas: o `Auditor` continua sem registrar evento algum.

Os identificadores AN-B1 não substituem a revisão independente: a G2 pode reabrir qualquer um deles ou apontar outros.

Lacunas identificadas durante essa revisão e registradas como pendências, sem correção na ocasião: `PEND-07` (`EV-17`) e `PEND-08` (`solicitante` em eventos `TEMPORAL` e `PROPAGACAO`). Ambas foram **deliberadas pelo Proprietário em 2026-11-13** (alternativa (A)) e a deliberação foi aplicada ao texto (Seção 2.5).

### 2.5. Deliberações do Proprietário (2026-11-13) e sua aplicação ao texto

As deliberações abaixo são **do Proprietário Humano**, registradas na pergunta de decisão desta sessão; o executor apenas as aplicou. A aplicação é documental e foi validada só pelos verificadores do executor (**não é revisão independente**); a G2 deve conferi-la.

| Pendência | Deliberação | Aplicação ao texto |
|---|---|---|
| `PEND-03` (delegação do aceite) | (A): aceite exclusivo do Proprietário | Sem alteração de regra (já aplicada na minuta). `PD-07` não é adotada e segue em `PROPOSTA` até a homologação; A-03 segue pendente |
| `PEND-04` (validade indeterminada) | (A): impedir atos progressivos e regularizar só por nova DAA | Sem alteração de regra (já adotada na minuta); sem alteração de `DAA.md` nem de `PAPEIS.md` |
| `PEND-07` (alcance de `P-03` e `PR-04` sobre `EV-17`) | (A): estender a `EV-17`, com efeito desde o conhecimento verificável | ME: `P-03` (Seção 5), `PR-04` (11.7), `TC-ME-103`; HO: 9.11.1 (item 6) e `TC-HO-46` (g) |
| `PEND-08` (`solicitante` em eventos `TEMPORAL` e `PROPAGACAO`) | (A): `solicitante` identifica a origem do efeito (fonte de tempo; evento de origem), sem identificar pessoa | ME: 14.1 (`solicitante`), 8.1 (passo 3), `TC-ME-61`; HO: 9.11.1 (item 1) |
| `PEND-06` (exceção de não afetação, `PD-06`) | (A): suprimir a exceção; toda derivada da cadeia é afetada | Sem alteração de regra (já aplicada na minuta); ME 11.4 (item 1), PB-02, `TC-ME-98` e a linha `PD-06` passam a citar a deliberação |
| `PEND-01` (destino das derivadas, `PD-10`) | (A): `EXPIRADA`, com motivos distintos | **Aplicada**: blocos promovidos ao texto vigente de `DAA.md` (Seções 5 e 5.4; versão 2.1.0), com autorização expressa do Proprietário |
| `PEND-02` (impedimento fora da execução, `PD-08`) | (A): aprovar `PD-08` com o item 2-A da DAA | **Aplicada**: item 2-A incorporado a `DAA.md` (Seção 5); ME 11.4.1 e 11.6, referências à DAA, `TC-ME-95` e `TC-ME-100` alinhados (o alinhamento da 11.6 e de outras referências só foi concluído na rodada de correção da G2, achado G2-03); cenário A aplicável e cenário B, alternativa não adotada; `PD-08` segue em `PROPOSTA` quanto à especificação da minuta |
| `PEND-05`, segunda questão (continuidade do Auditor em nova sessão) | (A2): o delegador registra a nova sessão comunicada pelo Auditor, com os efeitos do aceite de H1 e sem handoff | **Aplicada**: `EV-24` (`REGISTRAR_NOVA_SESSAO`), matriz 9.1, C-08, comunicação `NOVA_SESSAO`, item 10 da 9.11.1, `TC-ME-106` a `TC-ME-108`, `TC-HO-38` e `TC-HO-47` |
| N-16 (registro do recebimento do relatório de auditoria) | Manter o registro exclusivo do delegador do mandato | Sem alteração de regra; consta na linha da `PEND-05` (ME 19.4) |

A `PEND-08` (A) definiu `papel` = `FONTE_DE_TEMPO` ou `PROPAGACAO` como identificadores técnicos, que não são papéis de `PAPEIS.md`, e `sessao` como não aplicável. Esses identificadores são escolha de redação do executor, a confirmar na G2. As deliberações `PEND-05` (A2) e `PEND-01` e `PEND-02` (A) foram aplicadas, e a `DAA.md` foi emendada (versão 2.1.0); nada disso passou por G2 independente. Os identificadores `EV-24`, `REGISTRAR_NOVA_SESSAO` e `NOVA_SESSAO` e as condições do item 10 da 9.11.1 são desenho do executor sobre o escopo aprovado, a confirmar na G2.

### 2.6. Revisão G2 por subagente e rodada de correção mecânica

**Revisão.** Um subagente de modelo distinto do executor (Claude Opus 5.5, contexto novo; o executor é o Claude Sonnet 5.5) fez uma revisão independente, somente leitura, sobre o pacote de evidências da Etapa 4.2. **Veredito: REPROVADO nesta versão**, com 23 achados: nenhum P1, 8 P2 (G2-01 a G2-08) e 15 P3. O revisor confirmou o desenho central (estados, transições e eventos coerentes entre matrizes, grade 8.4 e diagrama; o `Auditor` não registra nada; nenhum caminho de handoff amplia autonomia) e não encontrou erro de mérito nas correções anteriores, exceto a reabertura parcial do AN-B1-01. O parecer está **fora do repositório** (pasta temporária da sessão). **Se esse subagente satisfaz o `PAPEIS.md`, Seção 3.2, é decisão do Proprietário**: ele é de modelo e contexto distintos, mas da mesma família e da mesma sessão do executor.

**Propostas do revisor (não são homologação):** aceitar `PD-01`, `PD-02`, `PD-04`, `PD-05`, `PD-09`, `PD-12`, `PD-14` e `PH-01` a `PH-05`; devolver para ajuste `PD-03`, `PD-06`, `PD-07`, `PD-08`, `PD-10`, `PD-11`, `PD-13`, `PD-15`, `PH-06` e `PH-07`; nenhuma recomendada para rejeição.

**Tratado na rodada de correção mecânica (autorizada pelo Proprietário, sem alterar regra):**

| Achado | O que foi feito |
|---|---|
| G2-03 | Referências à `DAA.md` 2.1.0 reescritas nas Seções 11.4, 11.6, 11.7 e 12.3 e na Seção 19 da `MAQUINA-DE-ESTADOS.md`; rótulo "ou não deliberada" removido do cenário B; `INV-29`, Seção 9.3 (item 1), `RQ-ME-21`, `RQ-ME-18` e `PD-07` deixam de condicionar a regra a deliberação pendente; exceção da `PD-06` registrada como histórica; linha de histórico que afirmava alinhamento inexistente corrigida; `HANDOFF.md` 6.4 e `PH-07` ajustados |
| G2-08 | Este relatório reatualizado (contradições sobre `PEND-05`, "sete tipos", N-16, aplicação das pendências, referência a `P-03`, blocos da DAA) |
| G2-07 (parcial) | `TC-ME-109` a `TC-ME-116` e `TC-HO-48` a `TC-HO-51`: substituição, revogação antes da DAA, condição de término, retificação, monotonicidade, `AUTONOMIA_EXCEDIDA`, `PERMISSAO_TECNICA_AUSENTE`, `SESSAO_NAO_ATIVA`, `TROCA_DE_MANDATARIO`, ciclo de complementação, `ESPECIALIDADE_INCOMPATIVEL`, `RISCO_NAO_TRATADO` |

**Decididas pelo Proprietário em 2026-11-13 e aplicadas (redação operacional do executor, a confirmar na nova G2):**

| Achado | Decisão do Proprietário | Aplicação |
|---|---|---|
| G2-01 | Ratificar e revisar: o texto final da `DAA.md` 2.1.0 foi aprovado por ele e a revisão independente fica para a nova G2 | Registro no histórico da `MAQUINA-DE-ESTADOS.md` e neste relatório; `DAA.md` não foi alterada |
| G2-02 | Declarar na minuta, sem emendar a DAA | `PR-04` declara que o "instante do fato" da DAA 5.4, item 6, é o nele definido |
| G2-05 | Retomada da derivada só após a revalidação da origem, com confirmação própria e respeitados os níveis de risco | `T-12`, 6.2, Exemplo 17.5 e `TC-ME-117` |
| G2-06 | O vencimento de mandato vinculado extingue só o mandato | `EXP-10`, `TC-ME-34` e `TC-ME-118` |

**Continua aberto (não tratado):**

- **G2-04 e G2-20 (decididos depois):** ver a Seção 2.7.
- **Teste que depende de decisão:** a janela da `PEND-07` na própria tarefa (ato progressivo entre o conhecimento verificável e o registro de `EV-17`) não tem teste, porque a regra não define o resultado nesse caso.
- **Demais P3 (G2-09 a G2-23):** não tratados nesta rodada.
- **Nova G2** depois das correções que o Proprietário autorizar.

### 2.7. Segunda revisão G2 por subagente e correções

**Revisão.** O mesmo tipo de revisor (subagente Claude Opus 5.5, contexto novo, somente leitura) revisou a versão posterior à Seção 2.6. **Vereditos:** `MAQUINA-DE-ESTADOS.md` e `HANDOFF.md` **REPROVADOS nesta versão**; `DAA.md` 2.1.0 e `README.md` **aprovados com ressalvas**. Achados novos: **0 P1, 4 P2 (ND-01 a ND-04) e 9 P3 (ND-05 a ND-13)**; o revisor confirmou o desenho central, as contagens, os links e que o `PAPEIS.md` é idêntico a `0be78cb`. O parecer está fora do repositório (pasta temporária da sessão). Vários defeitos eram **aplicações incompletas ou contraditórias, pelo executor, das decisões do Proprietário**; isso mostra o risco de depender das autochecagens do executor.

**Corrigido depois (decisões do Proprietário preservadas; redação do executor, a confirmar na nova G2):**

| Achado | Correção |
|---|---|
| ND-04 (`PEND-09`) | Registrada e deliberada pelo Proprietário, alternativa (A): C-11 e PR-05 ajustados; `TC-ME-123` |
| ND-01 | `autoridade_suspensora` em propagação = delegador da derivada (a origem só para rastreabilidade); `T-12` declara que a reserva da DAA 5.1 item 3 se cumpre pela revalidação da origem; ficha 7.7 item 10 qualificada |
| ND-02 | `EXP-10` aplicado por inteiro: ação de `DAA_EXPIRADA`, registro de `T-16` só da DAA, custódia do delegador do mandato (9.2), ficha 7.2, V-05 e `TROCA_DE_MANDATARIO` após o vencimento |
| ND-03 | Regra universal do delegador auditado (ME 8.1 e 9.1 nota 2; HO item 11, AU-02, `registrador`), com critério declarado no mandato |
| ND-05 a ND-10 | `EV-18` (estados, campos `natureza_origem` e `sessao_orfa`), `conhecimento_em` por inteiro, H1 em `SUSPENSA` sem exigência de ciência registrada, G2-19 em `T-05` e na ficha 7.3, `VALIDADE_INDETERMINADA` na 11.5.3, `TRANSICAO_NAO_PERMITIDA`, ajustes de testes |
| G2-02 (b) | `ENCERRAR` segue o `registrado_em` do `T-10` (EP-05) |
| ND-11, G2-01, G2-09 | Cláusula de termos por remissão dinâmica removida da DAA; ratificação registrada com o commit e o SHA-256 do texto; **os termos "custodiante", "mandato de planejamento ou de revisão", "ação progressiva" e "instante do fato" continuam sem definição própria na DAA** (risco aceito até a homologação) |
| ND-13 | Rótulos do `README.md` |

**Continua aberto:**

- **P3 não tratados:** parte do ND-12 (notas das linhas F-03 e F-11 da Seção 19.5); a abrangência da vedação do G2-19 (aplicada a qualquer agente, não ao Proprietário), a confirmar.
- **G2-22:** o relatório ficou fora do commit por decisão anterior do Proprietário e foi commitado depois, a pedido dele ("manda tudo"); continua sem referência no `README.md` e sem autoridade normativa.
- **Independência:** o Proprietário **reconheceu** depois o subagente como G2 independente (2026-11-13).
- **Nova G2** sobre a versão corrigida: as correções acima não foram revistas.

### 2.8. Terceira revisão por subagente e correções

**Revisão (a independência foi reconhecida pelo Proprietário depois, em 2026-11-13).** Vereditos: `MAQUINA-DE-ESTADOS.md` e `HANDOFF.md` **REPROVADOS nesta versão**; `DAA.md` e `README.md` **aprovados com ressalvas**/aprovado. Achados novos: **0 P1, 3 P2 (N1 a N3) e 10 P3 (N4 a N13)**. Confirmou 13 achados antigos como corrigidos, 8 como parciais, contagens corretas (33 invariantes, 24 eventos, 25 códigos, 17 transições, 123 e 53 casos de teste contíguos, 478 links), `PAPEIS.md` idêntico a `0be78cb`, `DAA.md` só diferente do que a Seção 7 declara, e que o `Auditor` continua sem registrar evento algum. Parecer fora do repositório.

**Corrigido depois:** N1 (PEND-09 (A) também no HANDOFF, em C-11 e em `TC-ME-100`/`TC-HO-41`); N3 e N11 (escopo único do delegador auditado nos dois documentos; mandato omisso como conflito); N4, N5, N6, N8, N9, N13 (premissa de `TC-ME-117`, `TC-ME-123`, referência de seção, `TRANSICAO_NAO_PERMITIDA`, `T-12`, sessão ativa sob custódia); parte de N12 (menções a `T-16`).

**Registrado como pendência e decidido depois pelo executor por delegação expressa do Proprietário ("resolve aí", 2026-11-13):** `PEND-10` (alcance da vedação do G2-19, N7) e `PEND-11` (custódia no vencimento de mandato e retorno ao mesmo mandatário, N2 e N10).

**Fica aberto (P3):** ficha 7.7 item 14 e Exemplo 17.2 (G2-13); "transcrição" no item 6 do HANDOFF 9.11.1 e "ato de recepção registrável" sem definição; ordem cronológica do histórico; notas das linhas de `PEND-02`, `PEND-06` e F-03/F-11. **Decidido pelo executor por delegação expressa do Proprietário ("resolve aí", 2026-11-13):** alcance do delegador auditado (vai além da letra da decisão G2-20), leitura da DAA 5.1 para derivada suspensa por propagação (sem emendar a 5.4, item 2) e risco dos termos da DAA sem definição própria, aceito até a homologação. O Proprietário pode rever essas decisões.

**Observação.** Cada rodada de autochecagem reduziu a gravidade, mas achou defeitos novos nas correções anteriores. Não há como afirmar que o texto está livre de defeitos; a quarta rodada aprovou com ressalvas, e as correções posteriores a ela não foram revistas.

### 2.9. Quarta revisão (G2 formal) e correções

O Proprietário reconheceu, em 2026-11-13, a revisão por subagente de modelo distinto como G2 independente. A rodada 4 (sobre o commit `a295b08`; parecer fora do repositório) deu: `MAQUINA-DE-ESTADOS.md` **APROVADO COM RESSALVAS**; `HANDOFF.md` **APROVADO COM RESSALVAS**; `DAA.md` 2.1.0 **APROVADO COM RESSALVAS** (de interpretação); `README.md` **APROVADO**. Achados novos: **0 P1, 0 P2, 5 P3 (D-01 a D-05)**; os três P2 da rodada 3 foram resolvidos. Conferidos: contagens, 479 links, `PAPEIS.md` idêntico a `0be78cb`, `DAA.md` só diferente do que a Seção 7 declara, `Auditor` sem registrar evento algum.

**Corrigido depois (`e19de08`):** D-01 (`TC-ME-118`, com o registro da custódia), D-02 (a custódia por vencimento cancela o handoff ativo: C-13, RA-07, HT-06, 16.1), D-03 (custódia integrada a 4.1, 6.2, 9.2 e V-05), D-04 (`TC-ME-123`), D-05 (mandato omisso em VA-02 e AU-03), `TC-HO-48` (b). **Objeção O-1** do revisor à leitura da DAA 5.1: atendida pelo executor, por delegação, com a leitura estrita (a revalidação da origem pelo Proprietário abrange expressamente as derivadas; `T-12`, Exemplo 17.5, `TC-ME-117`).

**Proposta do revisor para a homologação (não homologa):** aceitar `PD-01` a `PD-06` e `PD-08` a `PD-15` (`PD-13` dependia do O-1, agora atendido); rejeitar `PD-07`, mantendo a Seção 9.3, item 1 (`PEND-03` (A)); aceitar `PH-01`, `PH-02`, `PH-04` e `PH-05`; devolver `PH-03`, `PH-06` e `PH-07` para ajuste de uma frase, ou aceitá-las com a ressalva registrada.

**Fechado depois (`be6d6c5`):** os P3 declarados (G2-13 (i), ND-06 (d) e (e), ND-12 e a ordem do histórico). **Depende do Proprietário:** homologar, e A-03 a A-08.

---

## 3. Pendências humanas

As recomendações técnicas citadas são as **registradas nos documentos**; a decisão é do Proprietário Humano. **Todas deliberadas e aplicadas em 2026-11-13**, e N-16 também foi decidida (manter o registro exclusivo do delegador). Seguem sem decisão: a homologação das propostas (inclusive `PD-07` e `PD-08`) e A-03 a A-08.

### 3.1. Decisões de deliberação (`MAQUINA-DE-ESTADOS.md`, Seção 19.4): `PEND-01` a `PEND-11` (todas deliberadas e aplicadas em 2026-11-13; `PEND-10` e `PEND-11` pelo executor, por delegação)

| ID | Decisão a tomar | Alternativas registradas | Recomendação técnica registrada | Documentos afetados |
|---|---|---|---|---|
| `PEND-01` | Destino das derivadas quando a origem perde a autorização (encerramento ou expiração); aprovar ou não a redação proposta para a DAA, Seções 5 e 5.4 | (A) `EXPIRADA` com motivos distintos; (B) `ENCERRADA`; (C) `REVOGADA`; (D) 12º estado | (A), aprovando os blocos propostos da DAA. **Deliberado pelo Proprietário (2026-11-13): (A).** **Aplicado**: blocos promovidos ao texto vigente de `DAA.md` (versão 2.1.0) | `DAA.md` (blocos não vigentes das Seções 5 e 5.4); ME 11.4, 12.3, 12.7, `T-17`; `PD-10`, `PD-14` |
| `PEND-02` | Impedimento fora da execução (`PD-08`) | (A) aprovar `PD-08` com o item 2-A da DAA, Seção 5; (B) rejeitar ambos e restringir `T-13` a `EM_EXECUCAO` (cenário B, compatível com o texto vigente) | O documento registrava (A); uma revisão interna observou que (B) era a compatível com a DAA então vigente (observação, não decisão). **Deliberado pelo Proprietário (2026-11-13): (A).** **Aplicado**: `DAA.md` emendada; cenário A aplicável | `DAA.md` Seção 5 (bloco não vigente); ME 7.2, 7.4, 7.6, 7.8, 8.2 (`T-13`), 11.4.1, 11.6; `PD-08`, `PD-15` |
| `PEND-03` | Delegação do aceite (`PD-07`) | (A) aceite exclusivo do Proprietário; (B) delegador em `R0`–`R2` com mandato expresso; (C) autoridade humana designada em `R3`, após A-03 | (A) até a solução de A-03; reavaliar (B) depois. **Deliberado pelo Proprietário (2026-11-13): (A).** `PD-07` não adotada; A-03 pendente | ME 9.3, 8.2 e 8.3 (`T-10`), INV-29; `PAPEIS.md` (via A-03) |
| `PEND-04` | Validade indeterminada (`PD-11`) | (A) impedir atos progressivos e regularizar só por nova DAA; (B) presumir `23:59:59Z`; (C) presumir o fuso do Proprietário; (D) delegador completa a validade | (A), já adotada na minuta. **Deliberado pelo Proprietário (2026-11-13): (A).** | ME 12.6 (EXP-02), `T-07` (a); campo 14 da DAA |
| `PEND-05` | Registro de eventos de tarefas de auditoria (`PD-12`) e continuidade do Auditor em nova sessão sem handoff | (A) Auditor não registra nada; (B) Auditor registra os eventos da própria tarefa. Troca de sessão: (A1) manter `SUSPENDER`, `RETOMAR` e `T-07`; (A2) o delegador registra a nova sessão (exige evento novo) | (A), adotada na minuta; para a troca de sessão, (A2). **Deliberado pelo Proprietário (2026-11-13): primeira questão (A) com a B1; segunda questão (A2).** **Aplicado** (`EV-24`); N-16 decidida (manter só o delegador) | ME 9.1, C-08, 8.1; HO 6.4, 7, 9.11, 13.4; `PD-12`, `PH-07` |
| `PEND-06` | Exceção de não afetação de derivada pelo bloqueio da origem (`PD-06`) | (A) suprimir a exceção; (B) admitir, com ressalvas em PB-01, PR-02, INV-03, INV-27 e `T-07` (c), e registro exclusivo do Proprietário nas hipóteses da DAA 5.2 item 2 | (A); até a deliberação, aplica-se (A). **Deliberado pelo Proprietário (2026-11-13): (A).** Aplicado ao texto | ME 11.4 (item 1), PB-02; `PD-06`, `PD-13` |
| `PEND-07` | Alcance de `P-03` e `PR-04` sobre `EV-17` (impedimento sem transição): efeito restritivo anterior ao registro | (A) estender `P-03` e `PR-04` a `EV-17`, de modo que o efeito comece no conhecimento verificável (`recebida_em`), como no bloqueio; (B) manter o texto literal: `EV-17` produz efeito restritivo a partir do registro de `impedimentos_abertos`, sem retroação | (A), por coerência com PB-11. **Deliberado pelo Proprietário (2026-11-13): (A)**; aplicado ao texto | `P-03` (Seção 3); `PR-04` e `PR-06` (11.7); PB-04, PB-09, PB-11 (11.4.1); 4.1; 8.1 (`EV-17`); HO 9.11.1, itens 6 e 9; TC-ME-103; TC-HO-46 |
| `PEND-08` | Preenchimento do campo `solicitante` (Seção 14.1, obrigatório) em eventos com `origem_solicitacao` = `TEMPORAL` ou `PROPAGACAO` (expiração por vencimento, `EV-15`; por encerramento da origem, `EV-16`; transições em propagação), sem confundir com o `registrador` | (A) `solicitante` identifica a origem do efeito (fonte de tempo, em `TEMPORAL`; evento de origem, em `PROPAGACAO`), não uma pessoa; (B) `solicitante` coincide com o `registrador`; (C) `solicitante` passa a ser condicional, ausente nos eventos `TEMPORAL` e `PROPAGACAO` | Nenhuma recomendação registrada antes da deliberação. **Deliberado pelo Proprietário (2026-11-13): (A)**; aplicado ao texto | ME 14.1 e exemplo da 14.2; 8.1 (`EV-10`, `EV-12`, `EV-14`, `EV-15`, `EV-16`, passo 3); 8.2 (`T-11`, `T-13`, `T-15`, `T-16`, `T-17`); 9.1, nota 1; `PR-06`; `EP-06`; `EXP-07`; testes de eventos temporais ou propagados (`TC-ME-04`, `TC-ME-60`, `TC-ME-61`, `TC-ME-63`, `TC-ME-67`, `TC-ME-73`, `TC-ME-76`, `TC-ME-79` a `TC-ME-85`, `TC-ME-88`, `TC-ME-97`, `TC-ME-103`); HO 9.11.1, item 1 (sem alteração) |
| `PEND-09` | Validade dos atos progressivos da própria tarefa entre o conhecimento verificável e o registro de um ato restritivo (`SUSPENDER`, `REVOGAR`, `BLOQUEAR`, `EV-17`) | (A) ato com `registrado_em` igual ou posterior a `conhecimento_em` é inválido e vai para inventário, como em `PR-05`; (B) `C-11` prevalece e o efeito na própria tarefa começa no registro | (A), por coerência com `P-03`, `PR-05` e `PEND-07` (A). **Deliberação do Proprietário (2026-11-13): (A)**, aplicada em C-11 e PR-05, com `TC-ME-123` | `P-03`, `PR-04`, `PR-05`, C-11 |
| `PEND-10` | Alcance da vedação de emitir a DAA sobre minuta que o próprio agente redigiu | (A) qualquer agente, em qualquer papel, sem alcançar o Proprietário; (B) só quem acumula `Planejador` e `Orquestrador` | (A). **Decidido pelo executor por delegação: (A)**; aplicada em `T-05` e na ficha 7.3 | `T-05`; 7.2 item 8; 7.3 item 10; 9.1 |
| `PEND-11` | Custódia quando o mandato vinculado vence e retorno ao mesmo mandatário com mandato renovado | (A) custódia registrada pelo delegador como atributo de `EV-18`, sem alterar a `versao`, e renovação por novo H2 `TROCA_DE_MANDATARIO` ao mesmo `agent_id`; (B) vencimento exige novo mandatário distinto | (A). **Decidido pelo executor por delegação: registro (A) com `versao` +1; renovação (B)**; aplicado em 9.2 (f), `EV-18`, 14.1, V-05 e V-17 | EXP-10; 9.2; `INV-20`; 4.1 e 6.2; HO 6.1, 6.3, V-05, V-17 |

Observações: (i) as `PEND-07` e `PEND-08` foram registradas na revisão da B1 e deliberadas depois; nenhuma proposta foi homologada. (ii) A implementação da B1 (Seção 2.4) trata a primeira questão da `PEND-05` por autorização específica do Proprietário; a segunda questão (continuidade de sessão do Auditor) foi deliberada em (A2) e aplicada, em escopo aprovado. (iii) As `PEND-07` e `PEND-08` não constam da coluna de dependências da Seção 19.2. (iv) As situações "pendente de decisão humana" que constavam nas linhas da `PEND-07` e da `PEND-08` foram substituídas pelas deliberações.

### 3.2. Propostas dependentes de decisão

| ID | Decisão | Observação |
|---|---|---|
| `PD-07` | Delegar ou não o aceite (ver `PEND-03`) | `PEND-03` deliberada em (A): vale o aceite exclusivo do Proprietário (ME 9.3); `PD-07` não é adotada e permanece em `PROPOSTA` até a homologação. Depende de A-03 |
| `PD-08` | Aprovar ou rejeitar o bloqueio fora da execução (ver `PEND-02`) | `PEND-02` deliberada em (A) e aplicada: o item 2-A está na `DAA.md` (versão 2.1.0) e o cenário A é o aplicável; `PD-08` segue em `PROPOSTA` quanto à especificação da minuta e depende de homologação |
| `PD-01` a `PD-06`, `PD-09` a `PD-15`; `PH-01` a `PH-07` | Homologar, rejeitar ou devolver cada proposta | Total de **22 propostas** (15 `PD` e 7 `PH`; `PD-07` e `PD-08` estão na linha acima, mas contam nas 15). Todas estão em `PROPOSTA` com deliberação "Necessária". Nenhuma foi homologada |

### 3.3. N-16

- **Questão:** só o delegador do mandato de auditoria registra o recebimento do relatório (HO 6.4, 9.11, AU-03). Se o delegador estiver indisponível, a entrega fica parada.
- **Decisão (2026-11-13):** manter o registro exclusivo do delegador do mandato de auditoria, sem alteração de regra. O gargalo de disponibilidade do delegador permanece como limitação conhecida.
- **Documentos afetados:** `HANDOFF.md` 6.4, 7, 9.11, 13.4; `MAQUINA-DE-ESTADOS.md` 9.1, 9.2.
- **Situação documental:** a decisão consta na linha da `PEND-05` de `MAQUINA-DE-ESTADOS.md` (Seção 19.4); N-16 não tem identificador próprio nos documentos.

### 3.4. A-03 a A-08 (pendências herdadas da Etapa 4.1)

| ID | O que se sabe nos arquivos | Decisão ou insumo necessário | Documentos afetados |
|---|---|---|---|
| A-03 (P2) | Autoridade humana designada ausente de `PAPEIS.md` e das regras de segregação (ME 19.3; HO 19.3) | Decisão do Proprietário e **ajuste de `PAPEIS.md` (vigente)** | `PAPEIS.md`; ME 9.3, `T-12` em `R3`, `T-07` (d), INV-13; HO V-06, V-08; `PD-07`, `PD-12` |
| A-04 a A-08 (P3) | Os cinco temas são: segurança, simetria, verificação herdada em DAAs derivadas, expiração e subdesignação. **A correspondência entre cada número e cada tema não foi verificada.** O parecer G2 da Etapa 4.1 **não está armazenado no repositório** (ME 19.3) | Recuperar o parecer G2 da 4.1 ou confirmar a numeração; depois, decidir caso a caso | ME 11.1, 11.4, 11.4.1, 11.5.3, 12.3.1, 12.6, 15, 9.3; HO 13, 14.1 (RA-10), 16.2; `PD-05`, `PD-06`, `PD-07`, `PD-10`, `PD-11`, `PD-14`, `PD-15` |

Tratamento nas minutas: regra vigente preservada por referência; nenhum papel, competência ou autorização nova; nenhuma pendência resolvida.

---

## 4. Validações

### 4.1. Verificações automatizadas executadas

Scripts em Python escritos pelo executor, guardados **fora do repositório** (pasta temporária da sessão, não versionados). Última execução completa: sobre os arquivos atuais, após a emenda da `DAA.md`, a aplicação das deliberações `PEND-01` a `PEND-08` e N-16 e a rodada de correção mecânica da G2. **Os verificadores não detectaram os achados G2-03 e G2-08** (referências obsoletas e contradições de texto): "0 problemas" significa só que as verificações programadas passaram, não que o texto está livre de defeitos.

| Verificação | Resultado |
|---|---|
| `validate4.py` (15 verificações: links relativos; DAA × `0be78cb`; `PAPEIS.md` × `0be78cb`; unicidade de identificadores; `T-01` a `T-17` nas três matrizes; sequência dos casos de teste; cobertura positivo/negativo/fronteira por transição; eventos e "quem registra"; regras citadas definidas; fichas dos 11 estados; grade 8.4 × diagrama 16.1; PD/PH em `PROPOSTA`; termos residuais; códigos de erro; Auditor nunca remetente) | **0 problemas** |
| `validate5_extra.py` (8 verificações: prefixo `EVD-`; admissão de `EV-17`/`EV-23`; qualificadores de cenário; redações antigas ausentes; `PEND-01` a `PEND-11`; totais; histórico e rastreabilidade; status `PROPOSTA`) | **0 problemas** |
| `git diff --check` nos arquivos rastreados e nos não rastreados | Sem erros (somente avisos LF→CRLF do Git) |
| Fins de linha e espaços no fim de linha (`MAQUINA-DE-ESTADOS.md`, `HANDOFF.md`) | 0 CR; 0 linhas com espaço no fim |
| `DAA.md` × `0be78cb` | +18 / −16; as linhas substituídas são só as da emenda autorizada (cabeçalho, expiração, Seção 5.3 item 6, Seção 5.4); o `validate4.py` confere a lista |
| `PAPEIS.md` × `0be78cb` | Idêntico |
| `README.md` × `0be78cb` | +6 / −4 |

Observação: os verificadores têm totais fixos no código (por exemplo, 123 casos de teste de máquina de estados e 53 de handoff); foram atualizados manualmente a cada rodada. Não existe verificador versionado no repositório.

### 4.2. Contagens atuais (conferidas por varredura dos arquivos atuais, sem reutilizar contagens antigas)

| Elemento | `MAQUINA-DE-ESTADOS.md` | `HANDOFF.md` |
|---|---|---|
| Estados | 11 (ST-01 a ST-11) | — |
| Transições | 17 (`T-01` a `T-17`), presentes nas três matrizes (8.2, 8.3, 18.4) | — |
| Eventos | 24 (`EV-01` a `EV-24`) | — |
| Invariantes | 33 (`INV-01` a `INV-33`) | — |
| Códigos de erro (Seção 15) | 25 | usa os códigos da máquina de estados |
| Regras | `C` 13; `EXP` 10; `PR` 10; `PB` 11; `EP` 10; `RR` 4; `S` 8; `P` 9 | `HP` 10; `RA` 10; `AU` 6; `HS` 7; `HT` 7 |
| Validações | — | `V-01` a `V-18` (18); `VA-01` a `VA-07` (7) |
| Casos de teste | `TC-ME-01` a `TC-ME-123` (123) | `TC-HO-01` a `TC-HO-53` (53) |
| Propostas | `PD-01` a `PD-15` (15) | `PH-01` a `PH-07` (7) |
| Pendências de deliberação | `PEND-01` a `PEND-11` (11) | referencia as da ME (`PEND-01` a `PEND-11`) |
| Identificadores duplicados | Nenhum | Nenhum |

### 4.3. O que **não** foi executado

- **Os casos de teste (`TC-ME-*`, `TC-HO-*`) são apenas documentais.** Descrevem cenários e resultados esperados; nenhum foi executado, porque não há implementação.
- **Os diagramas Mermaid não foram renderizados.** Houve só inspeção textual e o cruzamento automatizado entre a grade 8.4 e as arestas do diagrama 16.1.
- Nenhuma verificação foi feita por ferramenta de terceiros ou por revisor independente.
- Os `TC-ME-*` e `TC-HO-*` criados ou ajustados na B1 (`TC-ME-61`, `TC-ME-101` a `TC-ME-108`, `TC-HO-42` a `TC-HO-47`) e os acrescentados na rodada de correção da G2 (`TC-ME-109` a `TC-ME-123`, `TC-HO-48` a `TC-HO-53`) também são só documentais.

### 4.4. Hashes SHA-256 e estado Git (arquivos atuais)

| Arquivo | SHA-256 (completo) | Bytes | Linhas | Última modificação |
|---|---|---|---|---|
| `README.md` | `21990cffc82adbe5984e4d2f2360371d331a9e5cf3db12683a7299f7c16e5c5b` | 7884 | 81 | 2026-11-13 17:46:27 |
| `PAPEIS.md` | `cd4948689e3172bdf52e03fed151710dca147929f8c0adccc5dfba7047ae8b57` | 17177 | 117 | 2026-11-12 19:08:23 |
| `DAA.md` | `e29166372e3a8c49a52dcfb5294f317c77f7b1675957a188c509dbfa3066d440` | 31872 | 227 | 2026-11-13 17:46:27 |
| `MAQUINA-DE-ESTADOS.md` | `1e228f0b8c663626e2f65db4dd3ffc937bf74d3771ec442d99a7536782b82cec` | 262283 | 1508 | 2026-11-13 20:00:54 |
| `HANDOFF.md` | `5cb65ae7f68bebc7cb54ff2f69a9750f2519a863f5ef894c09fbbf2db717132d` | 129234 | 922 | 2026-11-13 20:00:54 |

Este relatório não registra o próprio hash (auto-referência).

Estado Git no momento da verificação:

- Branch `feat/phase-4-organization`; HEAD `be6d6c5` (cinco commits novos sobre `0be78cb`, enviados ao GitHub).
- Modificados (não staged): nenhum arquivo rastreado.
- Não rastreado: nenhum (o relatório foi commitado no commit seguinte).
- **Staged: nenhum.** Sem tags no HEAD e sem stash.
- `PAPEIS.md` idêntico a `0be78cb`. `git diff --check` sem erros.
- Houve cinco commits e cinco pushes da branch de trabalho, por autorização do Proprietário; não houve merge, tag nem deploy. A prova é o estado do repositório, não um registro de comandos.

---

## 5. Revisão independente G2

| Aspecto | Situação |
|---|---|
| G2 da Etapa 4.2 | **Realizada quatro vezes, por subagente de modelo distinto (Claude Opus 5.5)**, as três primeiras com REPROVADO e a quarta, formal, com APROVADO COM RESSALVAS para a máquina de estados, o handoff e a DAA (Seções 2.6 a 2.9). Os pareceres não estão no repositório (só na pasta temporária da sessão), e o Proprietário **reconheceu**, em 2026-11-13, a independência (`PAPEIS.md`, 3.2). A quarta rodada deu APROVADO COM RESSALVAS; as correções posteriores a ela não foram revistas |
| Revisões feitas pelo executor | Autoverificação adversarial interna nas rodadas de correção, a revisão da quarta rodada (N-01 a N-16), a análise interna AN-01 a AN-04 e a revisão pontual da B1 (AN-B1-01 a AN-B1-05). Todas declaradas **não independentes** nos documentos (seções de histórico) |
| Achados atribuídos a revisão externa | F-16 e F-17 foram trazidos pelo Proprietário como resultado de revisão independente e foram corrigidos documentalmente; o parecer original **não está disponível** (não verificado), portanto **não é possível confirmar o encerramento integral dessa revisão** |
| Parecer G2 da Etapa 4.1 | Aprovada com ressalvas e, segundo `MAQUINA-DE-ESTADOS.md` 19.3, **não independente**; o parecer **não está armazenado** no repositório |
| Homologação | Nenhuma. Nenhum documento da 4.2 foi aprovado pelo Proprietário |

**Por que a revisão do executor não é independente.** `PAPEIS.md`, Seção 3.1, veda que quem implementou emita parecer de revisão independente sobre o próprio trabalho, e a Seção 3.2 estabelece que limpar o histórico ou abrir nova sessão com o **mesmo agente, modelo ou contexto de autoria** não satisfaz a Segregação de Funções; essa prática serve só como autochecagem preliminar do autor, nunca como revisão independente concluída. O agente que redigiu e corrigiu os documentos é o mesmo que fez as revisões internas; portanto elas não substituem a G2.

**O que falta.** O reconhecimento, pelo Proprietário, da independência da revisão por subagente (ou uma revisão por pessoa ou por outro agente, com parecer identificável e armazenado); a decisão sobre os achados que alteram regra (Seção 2.6); uma **nova G2** sobre a versão corrigida, cobrindo os cinco documentos; e, depois, a deliberação do Proprietário Humano sobre o parecer e sobre as propostas. A homologação é ato do Proprietário (`PAPEIS.md`, papel 1 e Seção 3.1, item 3).

---

## 6. Riscos residuais

Itens que impedem a homologação ou exigem atenção. Não são decisões nem novas regras.

1. **Tudo é proposta.** Nenhuma regra de `MAQUINA-DE-ESTADOS.md` ou `HANDOFF.md` está vigente. As 22 propostas (15 `PD` e 7 `PH`) aguardam homologação. As onze pendências foram deliberadas e aplicadas (`PEND-10` e `PEND-11` pelo executor, por delegação); a G2 por subagente encontrou aplicação incompleta (G2-03), corrigida na rodada mecânica, e a nova G2 deve reconferi-la.
2. **Decisões humanas abertas.** A **homologação** das propostas (PD-01 a PD-15 e PH-01 a PH-07) e a solução de A-03 a A-08. A G2 propõe aceitar `PD-01` a `PD-06` e `PD-08` a `PD-15`, rejeitar `PD-07` e devolver `PH-03`, `PH-06` e `PH-07` para ajuste de uma frase (ou aceitá-las com ressalva). O Proprietário reconheceu a G2 por subagente e delegou ao executor as decisões da `PEND-10`, da `PEND-11`, do delegador auditado, da leitura da DAA 5.1 (leitura estrita, após objeção do revisor) e do risco dos termos da DAA, e pode rever qualquer uma; **a homologação não foi delegada nem feita**.
3. **Emenda da DAA vigente sem G2 prévia.** A `DAA.md` foi emendada (versão 2.1.0) por autorização expressa do Proprietário antes da G2 independente. Em 2026-11-13 ele ratificou o texto final (G2-01), mas a revisão independente da emenda (item 2-A, expiração, Seção 5.3 item 6 e Seção 5.4) e a compatibilidade com `PAPEIS.md` continuam para a nova G2, e o Proprietário pode ter de reabri-la. A solução de A-03 exigirá alterar `PAPEIS.md`.
4. **`PEND-02` (A) aplicada.** O cenário A é o aplicável e o cenário B ficou como alternativa não adotada; a especificação mantém texto e testes do cenário B por rastreabilidade (`TC-ME-89` e `TC-ME-90` marcados), o que a G2 deve avaliar quanto a ruído e a possíveis contradições.
5. **Parecer G2 da 4.1 ausente.** A-04 a A-08 não podem ser verificadas nem resolvidas.
6. **Dependências cruzadas.** `PD-07` não é adotada (`PEND-03` (A)) e depende de A-03; `PD-12` e `PH-07` decorrem da `PEND-05` (deliberada); `PD-10` e `PD-14`, da `PEND-01` (deliberada); `PD-06`, da `PEND-06` (deliberada); `PD-15`, da `PD-08`. As `PEND-07` e `PEND-08` não constam da coluna de dependências da Seção 19.2.
7. **Alinhamento manual entre a DAA, a minuta e o README.** A G2 por subagente encontrou referências a redação "proposta" ou "não vigente" que o executor não havia removido e que os verificadores não detectaram; foram corrigidas na rodada mecânica, e a nova G2 deve reconferir que não restam outras.
8. **Interpretação do AN-04 não confirmada.** A restrição sobre impedimento próprio de uma origem que não está bloqueada não foi criada; se o Proprietário a quiser, é decisão nova.
9. **Verificações limitadas.** Casos de teste só documentais, Mermaid não renderizado, scripts de validação não versionados e com totais fixos.
10. **Rastreabilidade de N-16.** A decisão consta na linha da `PEND-05` (`MAQUINA-DE-ESTADOS.md`, 19.4); N-16 não tem identificador próprio nos documentos.
11. **Tudo está no Git.** Os documentos da Etapa 4.2 estão nos commits `0e24376`, `e31c87f`, `a295b08`, `e19de08` e `be6d6c5`; este relatório foi commitado no commit seguinte, a pedido do Proprietário. Como ele tem hashes e contagens, perde a atualidade a cada nova alteração dos documentos e deve ser reatualizado ou extinto após a homologação.
12. **README** ainda declara "Etapa 4.1 Vigente"; correto enquanto não houver homologação, mas terá de ser revisto quando houver.
13. **Deliberações recém-aplicadas, sem revisão independente.** A aplicação da `PEND-07` (A) (`P-03`, `PR-04`, `TC-ME-103`, `TC-HO-46`) e da `PEND-08` (A) (14.1, 8.1, `TC-ME-61`, 9.11.1) foi feita pelo executor; os identificadores `FONTE_DE_TEMPO` e `PROPAGACAO` do campo `papel` são escolha de redação a confirmar. A extensão de `P-03` e `PR-04` a `EV-17` não tem teste que exercite atos progressivos entre o conhecimento verificável e o registro na própria tarefa, porque a regra não define o resultado (G2-07; depende de decisão). A (A2) da `PEND-05` foi aplicada (`EV-24`, `NOVA_SESSAO`, item 10 da 9.11.1; desenho do executor sobre o escopo aprovado, a confirmar na G2).
14. **N-16 decidida sem alterar regra.** O gargalo de disponibilidade do delegador no registro do recebimento permanece como limitação conhecida.
15. **Sem limite inferior para o `ocorrido_em` declarado.** Decisão de projeto da correção do AN-B1-01: `INICIO`, `RETOMADA` e `CONCLUSAO` podem declarar instantes incoerentes com o ciclo, o que afeta só o histórico, sem efeito (a ordem real é dada pela `versao` e pelo estado efetivo). A G2 deve confirmar a escolha.
16. **Relatório de consolidação não é fonte normativa** e precisa ser reatualizado a cada nova alteração dos documentos.
17. **Achados ainda abertos.** Nenhum P3 declarado: G2-13 (i), ND-06 (d) e (e), ND-12 e a ordem do histórico foram fechados em `be6d6c5`, sem alterar regra. As correções feitas depois da quarta rodada (D-01 a D-05, a leitura estrita da DAA 5.1 e este fechamento) não foram revistas por uma quinta rodada, e não se afirma ausência de outros defeitos.
18. **Possíveis defeitos ainda não encontrados.** As revisões internas não são exaustivas e não substituem a G2; não se afirma ausência de outros defeitos.

---

## 7. Próximos passos (sequência mínima sugerida)

Sugestão técnica, não decisão. Cada passo depende do anterior. **Qualquer commit, congelamento de versão, etiqueta (tag), merge ou outra operação de Git depende de autorização expressa do Proprietário Humano**; os cinco commits e pushes feitos (`0e24376`, `e31c87f`, `a295b08`, `e19de08` e `be6d6c5`) foram autorizados por ele, e nenhum outro será feito sem autorização. **A Etapa 4.2 não está concluída**: só estará depois das deliberações, da G2 independente, das correções, da validação final e da homologação pelo Proprietário.

1. **Pendências restantes**: A-03 (decisão do Proprietário e ajuste de `PAPEIS.md`, que exige autorização expressa) e A-04 a A-08 (dependem do parecer G2 da 4.1), mais a homologação pelo Proprietário. As `PEND-01` a `PEND-08` e N-16 já foram deliberadas e aplicadas; a homologação de cada `PD` e `PH` é ato posterior.
2. **Recuperar o parecer G2 da 4.1** (ou confirmar a numeração de A-04 a A-08), **obter o parecer original da revisão externa de F-16 e F-17** e decidir A-03 se for destravar `PD-07`.
3. **Rodada de ajuste** para o que restar das decisões acima (A-03, se decidida, exige alterar `PAPEIS.md`, só com autorização expressa).
4. **Validação interna final antes da G2**: reexecutar os verificadores, conferir contagens e referências cruzadas e reatualizar este relatório.
5. **Preparar a versão para a G2, somente com autorização expressa do Proprietário.** A versão submetida deve ser **identificável** (por exemplo, por identificador de commit e SHA-256 dos cinco documentos, a critério do Proprietário) e **preservada**, para que o parecer se refira a um conteúdo exato. Esta operação **não foi realizada**.
6. **Revisão independente (G2)**, por revisor com contexto de autoria distinto (`PAPEIS.md`, 3.2), com parecer armazenado no repositório, cobrindo `MAQUINA-DE-ESTADOS.md`, `HANDOFF.md`, a `DAA.md` emendada (versão 2.1.0) e o `README.md`. **Uma primeira rodada foi feita por subagente (REPROVADO; Seção 2.6); é preciso nova rodada sobre a versão corrigida, e o Proprietário decide se o subagente conta como G2.**
7. **Correções decorrentes da G2** e nova validação (e nova versão identificável, também sob autorização expressa).
8. **Validação final**: verificadores sem problemas, ausência de achado P1 ou P2 em aberto e, para os P3, correção ou aceite expresso do Proprietário com risco residual registrado.
9. **Homologação pelo Proprietário** de cada `PD` e `PH` (ou rejeição); só então atualizar status (`PROPOSTA` → vigente), `README.md` e histórico, com o commit autorizado.
10. **Somente depois** considerar a Etapa 4.3. Esta atividade não a iniciou.

Evolução opcional (não decisão): versionar os verificadores em um módulo de validação do repositório, para que a revisão independente possa reexecutá-los.

---

## 8. Escopo e limitações deste relatório

- Atualizado por varredura dos arquivos atuais (fonte de verdade: `MAQUINA-DE-ESTADOS.md`, `HANDOFF.md`, `DAA.md`, `PAPEIS.md` e `README.md`) e pelo histórico das sessões disponível ao executor.
- Não altera outros documentos, não corrige pendências, não cria regras ou decisões e não presume aprovação de nenhuma proposta.
- Não declara a Etapa 4.2 concluída e não inicia a Etapa 4.3.
- Sem merge, tag ou deploy; commit e push da branch de trabalho só por autorização expressa (`0e24376`).
