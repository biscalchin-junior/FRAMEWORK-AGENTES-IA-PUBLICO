# CRONOGRAMA E FILA DE TAREFAS DE DESENVOLVIMENTO

> **Status:** Fila Oficial de Entregas do Projeto  
> **Regra de Fila:** Novas ideias ou correções fora do escopo aprovado vão para o **FIM** da fila (FIFO).  
> **Tipos de Itens:**  
> - `OP-xx`: Tarefas operacionais de código, banco de dados, frontend ou backend.  
> - `BU-xx`: Tarefas burocráticas, infraestrutura, contratação de serviços ou configurações de terceiros.

---

## 1. Tabela de Tarefas e Status

| ID | Tipo | Título da Tarefa | Status | Estimativa | Realizado | Commit / Evidência |
|---|---|---|---|---|---|---|
| OP-01 | Código | Setup do repositório, linter e scripts de build | [CONCLUÍDO] | 2h | 1h30 | `abc1234` |
| OP-02 | Código | Modelagem do schema de banco e migração inicial | [CONCLUÍDO] | 4h | 3h45 | `def5678` |
| OP-03 | Código | Implementação do fluxo de autenticação e sessões | [EM ANDAMENTO]| 6h | - | - |
| OP-04 | Código | Criação do CRUD principal do domínio | [PENDENTE] | 8h | - | - |
| BU-01 | Infra | Configuração de DNS e certificado SSL no proxy | [PENDENTE] | 2h | - | - |
| OP-05 | Código | Implementação de webhooks e gateway de pagamento | [PENDENTE] | 10h | - | - |
| OP-06 | Código | Suíte de testes ponta a ponta e auditoria pré-lançamento | [PENDENTE] | 6h | - | - |

---

## 2. Detalhamento dos Itens Ativos

### OP-03: Implementação do fluxo de autenticação e sessões
- **Status:** [EM ANDAMENTO]
- **Documento de Especificação:** `docs/temas/autenticacao.md`
- **Camadas Afetadas:** `api/routes/auth.ts`, `database/schema/users.ts`
- **Critério de Pronto (DoD):**
  1. Endpoint `/api/auth/login` e `/api/auth/register` implementados com Zod.
  2. Cookies com flags `HttpOnly` e `SameSite=Lax`.
  3. `pnpm test` cobrindo cenários de senha incorreta e usuário inexistente.
  4. Documentação de rotas atualizada em `docs/REFERENCIA-API.md`.

---

## 3. Backlog de Ideias Guardadas (Para Futuras Versões)
Itens que foram sugeridos durante as sessões, mas não foram autorizados para o escopo atual:
1. *IDEIA-01:* Adicionar suporte a login social com Google e GitHub.
2. *IDEIA-02:* Exportação de relatórios em formato PDF via Gotenberg.
