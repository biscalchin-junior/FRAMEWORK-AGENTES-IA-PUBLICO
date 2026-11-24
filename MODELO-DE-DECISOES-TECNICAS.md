# MODELO DE DECISÕES TÉCNICAS E ARQUITETURAIS (ADRS)

> **Status:** Padrão Operacional para Registro de Decisões Técnicas  
> **Aplicação:** Registro de escolhas de arquitetura, banco de dados, stacks, bibliotecas e integrações.

---

## 1. O Papel das Decisões Técnicas Documentadas

Decisões de engenharia tomadas verbalmente no chat se perdem na transição de sessões. Quando uma decisão não é documentada, outro agente de IA pode tentar reverter a escolha ou reabrir discussões já superadas.

Para consolidar o histórico de decisões e garantir estabilidade, o framework adota o formato padronizado de **ADR (*Architecture Decision Record*)**.

---

## 2. Estrutura Canônica de uma ADR

Cada decisão técnica relevante deve ser registrada em `docs/decisoes-tecnicas.md` ou em arquivos individuais em `docs/adrs/ADR-xxx-<titulo>.md`, seguindo estritamente este modelo:

```markdown
# ADR-001: [Título Conciso da Decisão Técnica]

- **Data de Registro:** AAAA-MM-DD
- **Responsável / Decisor:** [Nome do Proprietário / Arquiteto]
- **Estado Normativo:** [APROVADO | PROPOSTA | PENDENTE | DEPRECIADO]
- **Módulos Afetados:** [Lista dos módulos ou camadas impactadas]

---

## 1. Contexto e Problema
[Descrição clara do desafio técnico, limitação ou necessidade de negócio que motivou a decisão. Quais restrições de prazo, desempenho, custo ou segurança existiam?]

## 2. Alternativas Avaliadas
| Alternativa | Prós | Contras | Custo / Complexidade |
|---|---|---|---|
| **Opção A (Ex: Drizzle ORM)** | Leve, tipagem estrita, controle de SQL | Menos abstração mágica | Baixo |
| **Opção B (Ex: Prisma ORM)** | Rápido setup inicial | Engine pesada em Rust, overhead de query | Médio |

## 3. Decisão Escolhida e Justificativa
[Declaração explícita da alternativa escolhida e a fundamentação técnica para a escolha. Por que esta opção é superior às demais para este projeto específico?]

## 4. Consequências e Impactos
- **Pontos Positivos:** [O que o sistema ganha em performance, manutenibilidade, segurança ou velocidade]
- **Trade-offs / Desvantagens:** [O que a equipe/agentes terão que aceitar como custo ou restrição da escolha]
- **Impacto em Migrações e Código:** [O que muda no desenvolvimento diário]

## 5. Histórico e Revisões
- **AAAA-MM-DD:** Proposta inicial criada por [Agente/Autor].
- **AAAA-MM-DD:** Aprovada formally pelo proprietário [Nome].
```

---

## 3. Regras Inegociáveis para Agentes

1. **Agentes NÃO Aprovam Decisões Sozinhos:**
   Um agente de IA pode propor uma ADR registrando-a como **`PROPOSTA`**. Ele **nunca** pode alterar o status para **`APROVADO`** sem que o proprietário humano tenha dado a aprovação formal por escrito no chat.

2. **Decisão Aprovada é Requisito Vinculante:**
   Uma vez que uma ADR está marcada como **`APROVADO`**, nenhum agente pode tentar substituir a tecnologia, biblioteca ou padrão adotado sem autorização expressa.

3. **Revogação Explícita (`DEPRECIADO`):**
   Se uma decisão antiga for superada por uma nova tecnologia ou necessidade de escala, a ADR antiga não é apagada do histórico. Seu status é alterado para **`DEPRECIADO`**, com um link apontando para a nova ADR que a substituiu.
