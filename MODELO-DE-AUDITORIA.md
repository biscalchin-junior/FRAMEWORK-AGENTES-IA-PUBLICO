# MODELO UNIVERSAL DE AUDITORIA E MATRIZ DE CRITICIDADE

> **Status:** Padrão Operacional de Auditoria Independente  
> **Aplicação:** Auditorias documentais, arquiteturais, de segurança, de código, banco de dados e testes.

---

## 1. Princípios Invioláveis da Auditoria por IA

A função de auditoria é a garantia da robustez de um projeto de software. Para que a auditoria seja confiável:

> [!WARNING]
> **A Auditoria é Estritamente Somente Leitura.**  
> Uma sessão aberta para auditoria **NUNCA autoriza implementar correções**. O auditor tem o papel exclusivo de diagnosticar, apontar evidências e propor planos de ação. Misturar auditoria com implementação destrói a imparcialidade da análise.

1. **Evidência Obrigatória:** Cada achado deve citar arquivo exato, número de linha, trecho da documentação ou saída real de comando. Qualquer apontamento sem prova empírica deve ser classificado como **HIPÓTESE**.
2. **Diferenciação Rigorosa dos Achados:** O relatório deve diferenciar claramente entre:
   - **Problema Confirmado:** Falha reproduzível ou vulnerabilidade evidente com prova em código.
   - **Risco Potencial:** Cenário de borda ou fragilidade que pode se manifestar sob certas condições.
   - **Sugestão de Melhoria:** Refatoração cosmética ou otimização não bloqueante.
   - **Decisão Pendente:** Questão técnica ou de negócio ainda não deliberada pelo dono.
   - **Limitação da Análise:** Serviços, bancos remotos ou APIs externas que não puderam ser inspecionados.

---

## 2. Matriz Universal de Criticidade de Achados

Todo apontamento em relatórios de auditoria deve ser classificado em um dos 5 níveis:

| Severidade | Definição e Impacto | Prazo de Ação | Exemplo Típico |
|---|---|---|---|
| **CRÍTICO** | Risco de perda de dados, dinheiro, vazamento entre tenants, vulnerabilidade de auth, quebra total de build ou brecha grave de segurança. | Imediato / Bloqueante | Query sem filtro de tenant (`tenant_id`), token secreto commitado, cálculo financeiro gerando números negativos indevidos. |
| **ALTO** | Inconsistência grave entre documentação e código, falha em endpoint central, falta de migração de banco, ausência de tratamento de erro em transação. | Próxima etapa | Rota sem validação de schema Zod, tabela sem chave estrangeira necessária, contrato de serviço divergente do PRD. |
| **MÉDIO** | Ausência de testes em cenários de borda, acoplamento indevido entre módulos, duplicação de regras de negócio, lentidão potencial de query. | Backlog próximo | Módulo A fazendo SELECT direto na tabela do Módulo B, teste mockando o próprio comportamento que deveria validar. |
| **BAIXO** | Falta de tipagem estrita secundária, documentação interna com links quebrados, variáveis em desuso, pequenos desvios de estilo. | Oportunidade | Código com `any` onde era possível tipar, docstring desatualizada, importação não utilizada. |
| **INFORMATIVO** | Nota contextual, observação arquitetural, recomendação para versões futuras ou elogio a um padrão bem implementado. | Apenas informativo | Sugestão de migrar para novo recurso da linguagem em versão futura, registro de dependência externa bem isolada. |

---

## 3. Tipos de Auditoria Suportados pelo Framework

1. **Auditoria Documental:** Cruzamento de PRD, regras de negócio, especificações e referências de API para caçar contradições ou requisitos esquecidos.
2. **Auditoria Arquitetural:** Verificação de acoplamento, limites modulares (*Zero Cross-Queries*), padrões de camadas (UI $\leftrightarrow$ API $\leftrightarrow$ Domínio $\leftrightarrow$ Banco).
3. **Auditoria de Segurança:** Caça a credenciais expostas, falhas de autenticação/sessão, vulnerabilidades OWASP, injeções SQL e isolamento de tenants.
4. **Auditoria de Código:** Qualidade, complexidade ciclomática, tipagem TypeScript estrita, legibilidade e reutilização de utilitários existentes.
5. **Auditoria de Banco de Dados:** Integridade relacional, chaves estrangeiras, índices espaciais ou relacionais, migrações limpas e dados nulos.
6. **Auditoria de Desempenho:** Detecção de queries N+1, algoritmos de alta complexidade em loops, bundles de frontend excessivos e vazamentos de memória.
7. **Auditoria de Testes:** Cobertura de cenários de borda, testes falsos-positivos, qualidade de asserções e simulações realistas.

---

## 4. Estrutura Padrão do Relatório de Auditoria

Ao concluir uma auditoria, o agente deve gerar o relatório estruturado exatamente neste padrão:

```markdown
# RELATÓRIO DE AUDITORIA: [NOME DO ESCOPO/MÓDULO AUDITADO]

- **Data da Auditoria:** AAAA-MM-DD
- **Auditor:** [Agente de IA / Modelo Utilizado]
- **Modo:** Estritamente Somente Leitura (Sem alterações executadas)

---

## 1. Escopo e Limitações
- **Objeto Auditado:** [Arquivos, módulos ou documentos inspecionados]
- **Documentos de Referência Utilizados:** [Links para especificações cruzadas]
- **Limitações do Diagnóstico:** [O que não pôde ser testado ou verificado]

## 2. Quadro Resumo de Achados
| ID | Severidade | Categoria | Descrição Curta | Arquivo / Linha |
|---|---|---|---|---|
| ACH-01 | CRÍTICO | Segurança | Ausência de filtro tenant_id | `src/api/rotas.ts#L45` |
| ACH-02 | ALTO | Regra de Negócio | Cálculo de desconto divergente | `docs/regras.md#L110` |
| ACH-03 | MÉDIO | Testes | Falta teste para valor zero | `test/calculo.test.ts#L12` |
| ACH-04 | BAIXO | Tipagem | Uso de 'any' em retorno | `src/shared/types.ts#L88` |
| ACH-05 | INFORMATIVO | Arquitetura | Módulo bem isolado | `src/modules/billing/` |

## 3. Detalhamento dos Achados

### ACH-01: [Título do Achado]
- **Severidade:** CRÍTICO
- **Classificação:** Problema Confirmado
- **Evidência Empírica:** [Trecho de código ou saída de comando]
- **Impacto / Risco:** [O que acontece na prática se não for corrigido]
- **Recomendação Técnica:** [Como resolver de forma definitiva]

---

## 4. Plano de Ação Priorizado
1. **Ações Imediatas (Bloqueantes / Crítico / Alto):** ...
2. **Ações Secundárias (Médio / Baixo):** ...
3. **Decisões em Aberto que Dependem do Proprietário:** ...
```
