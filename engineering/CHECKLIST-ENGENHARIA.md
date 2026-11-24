# Checklist Unificado de Engenharia e Critérios de Conclusão (DoD)

**Versão:** 2.0.0  
**Área:** Engenharia e Qualidade (`engineering/`)  
**Status:** Vigente  
**Classificação de Risco:** R0 a R4  

---

## 1. Finalidade do Checklist de Engenharia

Este checklist define a **Definição de Conclusão (Definition of Done - DoD)** técnica para qualquer tarefa de implementação, correção ou refatoração de código executada por desenvolvedores humanos ou agentes de inteligência artificial.

Nenhuma tarefa pode ser marcada como concluída se não atender a todos os itens aplicáveis ao seu nível de risco operacional.

---

## 2. Verificações por Portão de Risco Operacional

### Portão R0 — Somente Leitura (Diagnóstico, Inspeção e Auditoria)
- [ ] **Inviolabilidade de Leitura:** Nenhum arquivo foi criado, editado, movido ou removido, e nenhum efeito colateral foi produzido no repositório.
- [ ] **Aderência ao Escopo e Evidências (`R03`):** As conclusões e diagnósticos estão estritamente dentro do escopo solicitado e acompanhados de evidências verificáveis (caminhos, linhas, diffs ou saídas de leitura). Não se exige compilação, execução de linters ou testes de aplicação em tarefas R0.

### Portão R1 — Baixo Impacto (Documentação, Ajustes Visuais e Configurações Simples)
- [ ] **Verificação Compatível com o Artefato:**
  - Se a alteração for exclusivamente em documentação Markdown: links relativos internos, referências cruzadas e formatação foram verificados (não há exigência de compilação TypeScript/Python).
  - Se houver alteração em código ou configuração tipada: o projeto passa pelos validadores de tipos (`strict`) e linters/formatadores pertinentes (`eslint`, `prettier`, `black`, `flake8`), quando disponíveis e aplicáveis.
- [ ] **Transparência sobre Ferramentas (`R11`):** Caso alguma ferramenta de validação não esteja disponível no ambiente de execução, a limitação foi explicitamente declarada no relatório sem afirmar sucesso não verificado.
- [ ] **Documentação Sincronizada (`R08`):** Diagramas Mermaid, índices ou referências afetadas refletem fielmente o estado real do repositório.

### Portão R2 — Lógica Comum de Aplicação
- [ ] **Princípios SOLID e Simplicidade (KISS/YAGNI):** Não há criação de objetos onipotentes (*God Objects*) nem abstrações desnecessárias; classes e funções mantêm responsabilidade clara.
- [ ] **Modelagem Proporcional (*Value Objects* vs Schemas Tipados):** Invariantes e conceitos ricos de domínio utilizam *Value Objects* quando justificado; DTOs de borda, filtros simples, componentes de interface e fluxos CRUD utilizam schemas tipados (ex.: Zod, Pydantic) e validação apropriada sem imposição artificial de abstrações de domínio.
- [ ] **Tratamento Determinístico de Erros:** Erros esperados de domínio são modelados via `Result/Either` ou *Exceções de Domínio Tipadas* (conforme a linguagem, o framework e as convenções do projeto) e tratados de forma determinística na camada de aplicação/transporte, garantindo que nunca terminem em erro HTTP `500` por falta de mapeamento.
- [ ] **Testes Unitários Eficazes:** Novos fluxos e regras de negócio possuem testes unitários com asserções significativas (baseline de referência configurável: $\ge 80\%$ de cobertura de branches nas regras alteradas, sem confundir cobertura numérica com qualidade dos testes).
- [ ] **Higiene do Trecho Alterado (`R07`):** Imports órfãos ou logs temporários introduzidos no trecho alterado foram removidos, encaminhando limpezas ou refatorações fora do escopo autorizado para a fila FIFO.

### Portão R3 — Autenticação, Dados Críticos, Integrações e APIs
- [ ] **Testes de Persistência e Integração (Quando Aplicável):** Quando a mudança envolver persistência em banco de dados ou integração que se beneficie de contêineres, os repositórios/endpoints foram validados com infraestrutura efêmera real (ex.: *Testcontainers*), sem exigir Docker em tarefas sem dependência de contêineres.
- [ ] **Testes Negativos de Autorização e Mutation Testing:** Rotas e regras protegidas contam com testes negativos contra acesso indevido (anti-BOLA/IDOR); *Mutation Testing* foi aplicado ou avaliado conforme criticidade do componente (especialmente cálculos financeiros, autorização, segurança e regras críticas) e perfil do projeto, em harmonia com [`engineering/ESTRATEGIA-TESTES.md`](./ESTRATEGIA-TESTES.md).
- [ ] **Contratos de API e RFC 9457 (Quando Envolver Endpoints):** Especificação OpenAPI sincronizada com a implementação e respostas de erro aderentes ao padrão RFC 9457 (*Problem Details*).
- [ ] **Eficiência de Consultas e Estratégia de Recuperação de Migrações (Quando Envolver Banco de Dados):** Ausência de consultas N+1 não tratadas e migrações de esquema com estratégia de recuperação validada conforme [`engineering/PADROES-BANCO-DADOS.md`](./PADROES-BANCO-DADOS.md) (*rollback* seguro ou *forward recovery* com backup/restore verificado e plano de contingência para operações destrutivas).
- [ ] **Rastreabilidade e Telemetria:** Operações críticas emitem logs estruturados seguros, métricas e contexto de correlação (`traceparent` / OpenTelemetry) quando aplicável à arquitetura do serviço.

### Portão R4 — Produção, Alta Disponibilidade e Migrações Críticas
- [ ] **Compatibilidade entre Versões (*Expand and Contract*):** Alterações estruturais de banco de dados utilizam estratégia progressiva sem indisponibilidade (*zero downtime*) e compatível entre releases.
- [ ] **Procedimento de Reversão Alinhado ao RTO/RPO:** Existe plano documentado e testado de reversão compatível com as metas de **RTO** e **RPO** do serviço definidas em [`security/BACKUP-RECOVERY.md`](../security/BACKUP-RECOVERY.md), diferenciando claramente rollback de aplicação (onde `< 15 minutos` permanece como meta recomendada para código stateless), desligamento via *feature flag*, migração reversa e restauração de dados, **jamais executando rollback de banco que provoque perda ou corrupção de dados**.
- [ ] **Análise de Desempenho em Consultas Críticas:** Queries e índices em tabelas volumosas foram inspecionados (ex.: `EXPLAIN ANALYZE` e criação concorrente fora de transação quando em PostgreSQL).
- [ ] **Idempotência Garantida:** Operações financeiras, cobranças e mutações críticas exigem e validam proteção contra repetição (`Idempotency-Key`).
- [ ] **Autorização Humana Expressa Registrada:** O Proprietário humano emitiu aprovação formal, específica e por escrito para a operação externa ou crítica ([`core/AUTONOMIA-E-AUTORIZACOES.md`](../core/AUTONOMIA-E-AUTORIZACOES.md)).

---

## 3. Protocolo de Bloqueio Imediato de Engenharia

O Pull Request ou a entrega do agente deve ser **rejeitado imediatamente** se qualquer um dos seguintes critérios for violado:
1. Existência de blocos `catch` vazios ou `except: pass` que silenciem erros sem tratamento justificado.
2. Inclusão de consultas SQL contendo concatenação ou interpolação direta de strings.
3. Testes automatizados falhando ou suprimidos via flags de bypass (`--no-verify`, `skipTests`).
4. Quebra de contrato de API pública sem incremento de versão maior (*Breaking Change* não versionado).
5. Introdução de dependência externa com licença viral incompatível, vulnerabilidade alta/crítica (CVSS $\ge 7.0$) ou abandono crítico comprovado sem análise e exceção formalmente homologada via ADR (conforme [`engineering/GESTAO-DEPENDENCIAS.md`](./GESTAO-DEPENDENCIAS.md) e [`security/SUPPLY-CHAIN.md`](../security/SUPPLY-CHAIN.md)).
