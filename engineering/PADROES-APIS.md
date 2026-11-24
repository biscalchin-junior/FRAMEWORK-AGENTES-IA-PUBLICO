# Padrões de Projeto e Governança de APIs

**Versão:** 2.0.0  
**Área:** Engenharia e Qualidade (`engineering/`)  
**Status:** Vigente  
**Classificação de Risco:** R2/R3  

---

## 1. Princípios de Design de Interfaces de Programação (APIs)

As APIs representam contratos formais de comunicação entre serviços e clientes. O design de uma API deve priorizar **previsibilidade, consistência de nomenclatura, robustez e retrocompatibilidade**.

Toda API desenvolvida no framework deve seguir os princípios do design pragmático RESTful e manter especificação formal atualizada.

---

## 2. Convenções RESTful e Semântica HTTP

### 2.1 Recursos no Plural e Verbos HTTP Corretos
- Rotas devem representar substantivos no plural, nunca ações imperativas:
  - **Correto:** `GET /api/v1/orders`, `POST /api/v1/orders`, `DELETE /api/v1/orders/{id}`
  - **Incorreto:** `GET /api/v1/getOrders`, `POST /api/v1/createOrder`, `POST /api/v1/deleteOrder`

### 2.2 Semântica Estrita de Métodos e Idempotência
| Método HTTP | Semântica | Idempotente? | Status de Sucesso Adequados |
| :--- | :--- | :---: | :--- |
| **GET** | Consulta e leitura de recursos sem alteração de estado. | Sim | `200 OK` |
| **POST** | Criação de recursos subordinados ou disparo de operações de processamento. | Não | `201 Created`, `200 OK`, `204 No Content` ou `202 Accepted` |
| **PUT** | Substituição integral do recurso existente. | Sim | `200 OK` ou `204 No Content` |
| **PATCH** | Atualização parcial de propriedades específicas do recurso. | Não garantidamente idempotente — depende da semântica da operação. | `200 OK` ou `204 No Content` |
| **DELETE** | Exclusão do recurso indicado. | Sim | `204 No Content` ou `200 OK` |

- **Semântica de Status para `POST`:** Nem toda requisição `POST` deve retornar `201 Created`. O status deve refletir o resultado real da operação:
  - `201 Created`: quando um novo recurso identificável é criado (acompanhado do header `Location`).
  - `200 OK`: processamento síncrono concluído com representação de resultado no corpo da resposta.
  - `204 No Content`: processamento síncrono concluído com sucesso sem corpo de resposta.
  - `202 Accepted`: solicitação recebida e aceita para processamento assíncrono em segundo plano.
- **Semântica de `PATCH`, Idempotência e Concorrência Otimista (`ETag` / `If-Match`):**
  - **Distinção entre Semântica HTTP e Implementação:** Pela especificação normativa do protocolo HTTP (RFC 9110 / RFC 5789), o método `PATCH` **não é idempotente por definição**. Uma implementação específica pode ser desenhada para produzir efeitos idempotentes no domínio (por exemplo, ao atribuir valores determinísticos a campos), enquanto outras operações de patch (como incrementos ou transformações relativas) produzem resultados distintos a cada chamada.
  - **Controle de Concorrência (`ETag` e `If-Match`) vs Deduplicação (`Idempotency-Key`):** Cabeçalhos condicionais como `ETag` e `If-Match` são mecanismos de **controle de concorrência otimista**, destinados a detectar conflitos de versão e impedir que atualizações sobrescrevam estados modificados por terceiros (*lost updates*). Esses mecanismos **não substituem** a deduplicação transacional por chave de idempotência (`Idempotency-Key`) quando o requisito for evitar o reprocessamento de mutações críticas em caso de retentativas de rede.

---

## 3. Padronização de Respostas de Erro (RFC 9457)

Para evitar que cada endpoint invente um formato de erro proprietário, todas as respostas com status `4xx` ou `5xx` devem aderir ao padrão **RFC 9457 (Problem Details for HTTP APIs)**:

```json
{
  "type": "https://api.empresa.com/errors/validation-failed",
  "title": "Erro de Validação nos Dados de Entrada",
  "status": 422,
  "detail": "O campo 'amount' deve ser maior que zero e 'email' é inválido.",
  "instance": "/api/v1/orders",
  "invalid_params": [
    {
      "name": "amount",
      "reason": "Deve ser um número positivo superior a 0.00"
    },
    {
      "name": "email",
      "reason": "Formato de e-mail inválido"
    }
  ]
}
```

---

## 4. Estratégia de Paginação em Alta Escala

Para coleções com mais de 50 registros, a paginação é obrigatória:

### 4.1 Paginação Baseada em Cursor (*Cursor-Based Pagination*) — Padrão Recomendado
- Ideal para feeds em tempo real e tabelas massivas. Evita o problema do salto de registros quando novos itens são inseridos entre requisições.
- Parâmetros: `GET /api/v1/events?limit=20&starting_after=ev_9a8b7c`
- Resposta:
  ```json
  {
    "data": [...],
    "has_more": true,
    "next_cursor": "ev_1f2e3d"
  }
  ```

### 4.2 Paginação Offset/Limit
- Permitida apenas para listagens administrativas estáticas onde o usuário precisa pular para uma página específica (`page=3&limit=25`). Deve impor teto rígido (`max_limit = 100`).

---

## 5. Versionamento e Contratos OpenAPI 3.1

1. **Versionamento por Caminho de URI:** O padrão adotado é o prefixo explícito de versão na rota (`/api/v1/`, `/api/v2/`). Alterações que quebrem retrocompatibilidade (*breaking changes*) exigem nova versão maior.
2. **Especificação OpenAPI 3.1 como Código:**
   - Toda API deve expor ou manter arquivo `openapi.yaml` / `openapi.json` sincronizado com a implementação.
   - O schema OpenAPI deve ser validado no pipeline de CI para garantir que o código implementado não divirja do contrato documentado.
