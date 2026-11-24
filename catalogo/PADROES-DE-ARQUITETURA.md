# CATÁLOGO DE PADRÕES ARQUITETURAIS REUTILIZÁVEIS

> **Status:** Catálogo de Engenharia e Arquitetura de Software  
> **Aplicação:** Projetos web, APIs, plataformas SaaS e sistemas transacionais.

---

## 1. Padrão: Monólito Modular (*Modular Monolith*)

### Por que adotar?
Microsserviços distribuídos no início de um projeto geram alto overhead de infraestrutura, latência de rede e complexidade de orquestração para agentes de IA. O **Monólito Modular** oferece o equilíbrio perfeito: um único repositório e deploy simples, mas com isolamento rigoroso entre módulos de negócio.

### Estrutura de Diretórios Recomendada:
```text
src/
├── modules/
│   ├── auth/                     # Módulo de Autenticação
│   │   ├── routes.ts             # Endpoints HTTP da rota
│   │   ├── service.ts            # Regras e contratos públicos
│   │   ├── repository.ts         # Acesso ao banco de dados deste módulo
│   │   └── types.ts              # Tipos e schemas Zod do módulo
│   ├── billing/                  # Módulo de Cobrança
│   └── catalog/                  # Módulo de Catálogo / Produtos
└── shared/                       # Utilitários, middlewares e tipos globais
```

---

## 2. Padrão: Limites Modulares Rígidos (*Zero Cross-Queries*)

### O Princípio:
> **Um módulo NUNCA executa consultas SQL diretas (`SELECT`, `JOIN`, `UPDATE`) nas tabelas internas de outro módulo.**

### Como implementar:
- Se o módulo de `billing` precisa saber o nome do cliente, ele **não faz** `JOIN users ON users.id = billing.user_id`.
- Ele invoca o contrato público `userService.getUserById(id)` ou consome um evento de domínio assíncrono.
- **Benefício:** Permite refatorar o schema interno do módulo `users` sem quebrar silenciosamente consultas espalhadas em outros 5 módulos do sistema.

---

## 3. Padrão: Multi-Tenancy Lógico com Row-Level Security (RLS)

### Por que adotar?
Em aplicações SaaS multi-tenant, separar bancos de dados por cliente encarece a infraestrutura e complica as migrações. O multi-tenancy lógico compartilhado em um único banco PostgreSQL com **Row-Level Security (RLS)** garante segurança militar no nível do motor do banco.

### Diretrizes de Implementação:
1. Toda tabela que armazena dados de cliente possui a coluna obrigatória `organization_id` (ou `tenant_id`).
2. O middleware de autenticação define a variável de sessão no banco no início de cada requisição:
   ```sql
   SET LOCAL app.current_organization_id = 'org_123';
   ```
3. A política de RLS filtra automaticamente todas as linhas:
   ```sql
   CREATE POLICY tenant_isolation_policy ON orders
   USING (organization_id = current_setting('app.current_organization_id', true));
   ```
4. Mesmo que o desenvolvedor ou o agente esqueça a cláusula `WHERE organization_id = ...`, o banco bloqueia qualquer linha de outro tenant.

---

## 4. Padrão: Arquitetura em 4 Camadas Limpas (*Clean Layers*)

```text
┌────────────────────────────────────────────────────────┐
│ 1. CAMADA DE APRESENTAÇÃO / UI                         │
│    • Telas React / Next.js / Componentes Tailwind     │
│    • Apenas renderização e captura de eventos          │
└──────────────────────────┬─────────────────────────────┘
                           │
┌──────────────────────────▼─────────────────────────────┐
│ 2. CAMADA DE BORDA / API ROUTES                        │
│    • Validação estrita de entrada com Zod / Schemas   │
│    • Autenticação, autorização de tenant e HTTP status │
└──────────────────────────┬─────────────────────────────┘
                           │
┌──────────────────────────▼─────────────────────────────┐
│ 3. CAMADA DE DOMÍNIO / SERVIÇOS PUROS                  │
│    • Regras de negócio, cálculos financeiros, fluxos  │
│    • Testável com testes unitários puros (sem banco)   │
└──────────────────────────┬─────────────────────────────┘
                           │
┌──────────────────────────▼─────────────────────────────┐
│ 4. CAMADA DE PERSISTÊNCIA / BANCO                      │
│    • Drizzle / PostgreSQL / SQLite / Migrações        │
│    • Transações atômicas e integridade relacional      │
└────────────────────────────────────────────────────────┘
```
