# CATÁLOGO DE PADRÕES DE ENGENHARIA DE SOFTWARE E CÓDIGO

> **Status:** Catálogo Técnico de Boas Práticas  
> **Aplicação:** Desenvolvimento diário, testes, tratamento de dados e segurança de transações.

---

## 1. Segurança de Tipos de Ponta a Ponta (*End-to-End Type Safety*)

1. **Proibição de `any` e Casts Forçados:**
   O uso de `any` ou `as unknown as Type` anula os benefícios do compilador. Toda estrutura de dados deve possuir interface ou tipo explícito.
2. **Validação na Borda da API com Schemas (Zod / Valibot):**
   Nunca tipar parâmetros de entrada confiando cegamente no cliente. Use schemas para validar e inferir tipos:
   ```typescript
   export const CreateOrderSchema = z.object({
     customerId: z.string().uuid(),
     amountInCents: z.number().int().positive(),
     items: z.array(z.object({ sku: z.string(), quantity: z.number().int().min(1) }))
   });
   export type CreateOrderInput = z.infer<typeof CreateOrderSchema>;
   ```

---

## 2. Precisão Financeira e Numérica

1. **Nunca use Float ou Double para Dinheiro:**
   Operações como `0.1 + 0.2` em ponto flutuante resultam em `0.30000000000000004`, gerando discrepâncias em balanços financeiros.
2. **Duas Abordagens Aprovadas:**
   - **Inteiros em Centavos:** Armazenar `R$ 10,50` como `1050` (inteiro) no banco e na API. Formatar apenas na camada de apresentação visual.
   - **Tipos Decimais Fixos (`NUMERIC(15, 2)` / `Decimal.js`):** Utilizar tipos com precisão arbitrária fixa para moedas e taxas complexas.

---

## 3. Idempotência em Transações e Webhooks

1. **Chaves de Idempotência (*Idempotency Keys*):**
   Toda rota que processa cobrança, emissão de nota, disparo de e-mail transacional ou recebimento de webhook deve aceitar ou gerar uma chave de idempotência única.
2. **Proteção contra Retentativas de Rede:**
   Se um gateway de pagamento retentar o mesmo webhook 3 vezes devido a timeout, o backend deve consultar o hash da mensagem. Se já processado, retorna `200 OK` imediatamente sem duplicar o lançamento no banco.

---

## 4. Script de Loop Fechado Unificado (`pnpm check` ou `npm run check`)

Todo repositório governado pelo framework deve disponibilizar um script unificado no `package.json` (ou `Makefile`):

```json
{
  "scripts": {
    "typecheck": "tsc --noEmit",
    "lint": "eslint . --max-warnings 0",
    "test": "vitest run",
    "build": "vite build",
    "check": "pnpm typecheck && pnpm lint && pnpm test"
  }
}
```

O comando `pnpm check` executa toda a suíte de uma só vez, servindo como o portão de validação (*quality gate*) obrigatório antes de qualquer commit.

---

## 5. Tratamento Defensivo e Estruturado de Erros

1. **Erros de Domínio Conhecidos:**
   Devem estender uma classe base de erro da aplicação (ex: `AppError`) contendo código legível por máquina, mensagem amigável e status HTTP correspondente.
2. **Blindagem de Erros Internos:**
   Erros não capturados (`500 Internal Server Error`) devem ser interceptados por um middleware global que grava o stack trace completo no log interno, mas retorna para o usuário apenas uma mensagem genérica e um código de rastreio (`incidentId`).
