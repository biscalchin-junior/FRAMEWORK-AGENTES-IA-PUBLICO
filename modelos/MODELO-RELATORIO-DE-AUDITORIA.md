# RELATÓRIO DE AUDITORIA TÉCNICA: [NOME DO ESCOPO / MÓDULO]

- **Data da Execução:** AAAA-MM-DD
- **Auditor Responsável:** [Agente de IA / Modelo Utilizado]
- **Modo Operacional:** Estritamente Somente Leitura (Sem alterações executadas)
- **Status Geral:** [APROVADO / REQUER AÇÃO IMEDIATA / REQUER AJUSTES]

---

## 1. Escopo e Limitações

- **Objeto Auditado:** [Módulo, rota, documento ou subsistema avaliado]
- **Documentos de Referência Cruzados:**
  - `docs/PRD-PRODUTO.md`
  - `docs/ARQUITETURA.md`
  - `docs/MODELO-DE-DADOS.md`
- **Limitações do Diagnóstico:** [Serviços externos não testados, bancos de dados remotos inacessíveis ou chaves externas simuladas por mocks]

---

## 2. Quadro Resumo de Achados por Severidade

| ID | Severidade | Categoria | Descrição Curta do Achado | Arquivo / Linha de Referência |
|---|---|---|---|---|
| ACH-01 | CRÍTICO | Segurança / RLS | Rota de exclusão sem filtro de tenant_id | `src/api/routes/order.ts#L45` |
| ACH-02 | ALTO | Regra de Negócio | Cálculo de taxa divergente do PRD | `src/domain/fees.ts#L22` |
| ACH-03 | MÉDIO | Banco de Dados | Tabela de logs sem índice na coluna data | `src/database/schema/logs.ts#L15` |
| ACH-04 | BAIXO | Tipagem / Lint | Uso de cast forçado 'as any' em utilitário | `src/shared/utils.ts#L33` |
| ACH-05 | INFORMATIVO | Arquitetura | Módulo de autenticação perfeitamente desacoplado | `src/modules/auth/` |

---

## 3. Detalhamento dos Achados

### ACH-01: Rota de Exclusão sem Filtro de Tenant
- **Severidade:** `CRÍTICO`
- **Classificação:** Problema Confirmado
- **Evidência Empírica:**
  ```typescript
  // src/api/routes/order.ts linha 45:
  await db.delete(orders).where(eq(orders.id, req.params.id));
  // Falta: and(eq(orders.id, req.params.id), eq(orders.tenantId, req.tenantId))
  ```
- **Impacto / Risco:** Um usuário autenticado pode excluir pedidos de outras organizações caso descubra ou adivinhe o ID do pedido (vulnerabilidade grave de IDOR).
- **Recomendação Técnica:** Adicionar a condição obrigatória de tenant na cláusula WHERE ou ativar Row-Level Security no banco.

### ACH-02: Cálculo de Taxa Divergente do PRD
- **Severidade:** `ALTO`
- **Classificação:** Problema Confirmado
- **Evidência Empírica:** O PRD define taxa de 2,5%, mas o código está aplicando 3,0% fixo.
- **Impacto / Risco:** Cobrança indevida de clientes, gerando passivo de contestação.
- **Recomendação Técnica:** Alinhar o multiplicador da função com a constante definida no PRD.

---

## 4. Plano de Ação Priorizado

1. **Ações Imediatas (Bloqueantes / Segurança):**
   - Corrigir a query de exclusão em `order.ts` adicionando a checagem de tenant (ACH-01).
2. **Ações Secundárias (Qualidade / Regra de Negócio):**
   - Corrigir o multiplicador da taxa em `fees.ts` (ACH-02).
   - Adicionar índice na tabela de logs (ACH-03).
3. **Decisões em Aberto que Dependem do Proprietário:**
   - Confirmar se a taxa de 2,5% do PRD permanece válida para o plano básico.
