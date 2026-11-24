# CLASSIFICAÇÃO OPERACIONAL DE RISCO (R0 A R4)

> **Área:** `core/` — Governança Universal  
> **Status:** Norma de Avaliação de Risco e Controles Técnicos  
> **Aplicação:** Todas as tarefas de desenvolvimento, revisão e publicação assistidas por IA.

---

## 1. Princípio da Proporcionalidade de Risco

Nem toda alteração em um repositório de software carrega o mesmo potencial de dano. Exigir cerimônias complexas para um ajuste de texto gera lentidão desnecessária; dispensar verificações rígidas em regras financeiras ou de autenticação gera desastres operacionais.

O framework adota uma **Matriz de Classificação de Risco de 5 Níveis (R0 a R4)**, ponderada por três critérios objetivos:
1. **Impacto:** O tamanho do dano potencial a usuários, dados ou faturamento caso a alteração falhe.
2. **Reversibilidade:** A facilidade e a velocidade para reverter a alteração (*rollback* limpo vs. corrupção irreversível).
3. **Alcance da Mudança:** O número de módulos, rotas, tabelas ou integrações afetadas.

---

## 2. A Matriz Operacional de Risco (R0 a R4)

| Nível | Tipo de Atividade | Reversibilidade | Controles e Verificação Obrigatória | Exemplo Prático |
|:---:|---|:---:|---|---|
| **R0** | **Leitura e Diagnóstico** | N/A (Passivo) | Modo somente leitura; sem efeitos colaterais no repositório. | Inspeção de código, leitura de documentação, auditorias e testes de sonda. |
| **R1** | **Visual ou Documental Simples** | Trivial | Linting e revisão humana proporcional; sem quebra funcional. | Correção de textos em documentação, ajuste cosmético de espaçamento CSS. |
| **R2** | **Funcionalidades e Integrações Comuns** | Rápida via Git | Validação em loop fechado (`typecheck` + testes unitários + testes de integração). | Criação de novos endpoints padrão, novos componentes React, filtros de busca. |
| **R3** | **Auth, Dados Sensíveis, Pagamentos e Regras Críticas** | Complexa | Revisão adversarial ativa, cobertura estrita de cenários de borda e alocação de modelo avançado. | Lógica de cálculo de juros/descontos, isolamento multi-tenant (RLS), fluxos de login/sessão. |
| **R4** | **Produção, Exclusão, Migração Destrutiva e Credenciais** | Crítica / Irreversível | **Autorização expressa obrigatória**, plano de contingência e backup prévio verificado. | Deploy em produção, push na `main`, `DROP TABLE`, rotação de chaves reais, exclusão de dados. |

---

## 3. Diretriz de Não-Extrapolação de Autorização

> [!CAUTION]
> **Autorizar R2 ou R3 não autoriza R4.**  
> A aprovação concedida para uma tarefa é estritamente pontual e não se estende para operações subsequentes ou de maior risco.

### Exemplos Práticos de Não-Extrapolação:
1. **Geração de Migração de Banco:**  
   O usuário autorizar o comando `drizzle-kit generate` (R2: criação do arquivo de migração local) **NÃO autoriza** rodar `drizzle-kit migrate` contra o banco de homologação ou produção (R4).
2. **Correção de Endpoint em Desenvolvimento:**  
   O usuário autorizar o commit de uma correção na branch `desenvolvimento` (R2) **NÃO autoriza** realizar merge na `main` ou disparar a pipeline de deploy (R4).
3. **Diagnóstico de Lentidão:**  
   A solicitação para analisar por que uma query está lenta (R0) **NÃO autoriza** reescrever o schema do banco ou excluir índices existentes (R3/R4).

---

## 4. Alocação de Modelos de IA por Nível de Risco

Para otimizar custos e preservar a atenção dos modelos mais caros:
- **R0 / R1:** Modelos rápidos e econômicos (ex: Claude Haiku, Gemini Flash-Lite).
- **R2:** Modelos padrão de engenharia diária (ex: Claude Sonnet, Gemini Flash, GPT-4o).
- **R3 / R4:** Modelos avançados com raciocínio profundo e capacidade de revisão adversarial (ex: Claude Opus, Gemini Pro, OpenAI o1/o3-mini).
