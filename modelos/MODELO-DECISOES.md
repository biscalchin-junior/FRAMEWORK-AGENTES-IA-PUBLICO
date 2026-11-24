# REGISTRO DE DECISÕES TÉCNICAS E ARQUITETURAIS (ADRS)

> **Projeto:** [NOME DO PROJETO]  
> **Status:** Catálogo Vivo de Decisões de Engenharia  
> **Aviso:** Agentes de IA podem propor decisões com status `PROPOSTA`, mas **nunca** podem marcar como `APROVADO` sem o aval explícito do proprietário.

---

## Índice de Decisões Registradas

| ID | Data | Título da Decisão Técnica | Status | Decisor |
|---|---|---|---|---|
| [ADR-001](#adr-001-escolha-do-orm-e-gerenciamento-de-migracoes) | AAAA-MM-DD | Escolha do ORM e gerenciamento de migrações | APROVADO | [Proprietário] |
| [ADR-002](#adr-002-estrategia-de-isolamento-multi-tenant) | AAAA-MM-DD | Estratégia de isolamento multi-tenant (RLS) | APROVADO | [Proprietário] |
| [ADR-003](#adr-003-gateway-de-pagamento-para-assinaturas) | AAAA-MM-DD | Gateway de pagamento para assinaturas | PROPOSTA | [Agente de IA] |

---

## Detalhamento das Decisões

### ADR-001: Escolha do ORM e Gerenciamento de Migrações
- **Data de Aprovação:** AAAA-MM-DD
- **Decisor:** [Nome do Proprietário]
- **Status:** `APROVADO`
- **Módulos Afetados:** Camada de banco de dados (`packages/database`)

#### 1. Contexto do Problema
O projeto necessita de uma camada de acesso a dados que garanta tipagem estrita de ponta a ponta com TypeScript, baixa latência de execução e migrações SQL transparentes e auditáveis.

#### 2. Alternativas Avaliadas
- **Opção A (Drizzle ORM):** Leve, sem engine pesada, controle direto de SQL, excelente suporte a tipos TypeScript.
- **Opção B (Prisma ORM):** Fácil setup inicial, porém engine pesada em Rust, overhead de query e abstração excessiva de SQL.

#### 3. Decisão Escolhida e Justificativa
Aprovada a **Opção A (Drizzle ORM)**. A ausência de overhead em tempo de execução e o controle estrito sobre as queries geradas são essenciais para a performance e clareza do modelo.

#### 4. Consequências
- Todas as tabelas devem ser modeladas nos schemas TypeScript do Drizzle.
- Migrações são geradas via `drizzle-kit generate` e aplicadas via script automatizado.
