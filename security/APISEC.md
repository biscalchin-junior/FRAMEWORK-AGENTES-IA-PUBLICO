# Segurança em APIs (APISec) e OWASP API Top 10

**Versão:** 2.0.0  
**Área:** Segurança e Defesa em Profundidade (`security/`)  
**Status:** Vigente  
**Classificação de Risco:** R3/R4  

---

## 1. Princípios de Arquitetura de APIs Seguras

APIs REST, GraphQL ou gRPC constituem a interface primária de comunicação de sistemas modernos. Toda API projetada ou codificada com auxílio de agentes de inteligência artificial deve operar sob a premissa de desconfiança mútua (*Zero Trust*), validando rigorosamente autenticação, autorização e payload em cada requisição.

---

## 2. Mitigação do OWASP API Security Top 10

| ID OWASP API | Vulnerabilidade | Risco | Mitigação Obrigatória |
| :--- | :--- | :---: | :--- |
| **API1:2023** | **BOLA (Broken Object Level Authorization)** | R4 | Verificar se o usuário autenticado é o proprietário legítimo do recurso solicitado antes de retornar ou modificar os dados (ex.: checar `order.user_id === session.user_id`). Nunca confiar exclusivamente no ID passado na rota (`/api/orders/{id}`). |
| **API2:2023** | **Broken Authentication** | R4 | Adotar padrões comprovados (OAuth 2.0 / OIDC com PKCE). Impor expiração curta de tokens de acesso, rotação de refresh tokens e proteção contra reutilização. |
| **API3:2023** | **BOPLA (Broken Object Property Level Auth)** | R3 | Bloquear *Mass Assignment*. Validar schemas de entrada para aceitar apenas campos permitidos (ex.: impedir que o usuário envie `"is_admin": true` no payload de atualização cadastral). |
| **API4:2023** | **Unrestricted Resource Consumption** | R3 | Impor *Rate Limiting* por IP e por usuário autenticado, limites estritos de tamanho de payload (`request body limit`), paginação obrigatória (`max_limit = 100`) e timeouts em consultas pesadas. |
| **API5:2023** | **BFLA (Broken Function Level Auth)** | R3 | Proteger rotas administrativas com verificações explícitas de papéis/permissões no backend. Nunca depender da ausência de botões no frontend para restringir funções críticas. |
| **API6:2023** | **Unrestricted Access to Sensitive Flows** | R3 | Proteger fluxos de negócio críticos (ex.: compra de ingressos, envio de SMS/OTP, recuperação de senha) contra bots e automação abusiva via CAPTCHA invisível, fila ou análise comportamental. |
| **API7:2023** | **Server Side Request Forgery (SSRF)** | R4 | Proibir que endpoints realizem requisições HTTP para URLs fornecidas pelo cliente sem allowlist rígida de domínios confiáveis e bloqueio de IPs privados/loopback. |
| **API8:2023** | **Security Misconfiguration** | R3 | Padronizar mensagens de erro sem vazar stack traces; restringir CORS (*Cross-Origin Resource Sharing*) aos domínios estritamente autorizados; configurar headers de segurança. |
| **API9:2023** | **Improper Inventory Management** | R2 | Manter catálogo e documentação OpenAPI/Swagger rigorosamente atualizados. Desativar endpoints obsoletos (*Shadow APIs* e *Zombie APIs*). Versionar rotas (`/api/v1/`, `/api/v2/`). |
| **API10:2023**| **Unsafe Consumption of APIs** | R3 | Validar e sanitizar todo dado recebido de APIs de terceiros como Nível 7 (*Tainted Input*). Utilizar timeouts defensivos e circuitos de proteção (*Circuit Breaker*). |

---

## 3. Padrões de Autenticação e Gestão de Tokens JWT

Ao emitir ou validar JSON Web Tokens (JWT):
1. **Fixação de Algoritmo (*Algorithm Pinning*):** Exigir explicitamente algoritmo assimétrico seguro (ex.: `RS256`, `ES256`) ou `HS256` com chave de alta entropia (mínimo 256 bits). **Rejeitar categoricamente tokens com `alg: "none"`**.
2. **Validação Integral dos Claims:** O validador do backend deve conferir compulsoriamente:
   - `exp` (Expiration Time): Rejeitar tokens vencidos sem tolerâncias excessivas.
   - `nbf` (Not Before) e `iat` (Issued At).
   - `iss` (Issuer): Deve coincidir exatamente com o emissor configurado.
   - `aud` (Audience): Deve coincidir com a aplicação alvo.
3. **Revogação de Tokens:** Manter lista de invalidação rápida (*Blacklist/Revocation Store* em Redis com TTL igual ao tempo residual do token) para permitir logout efetivo antes da expiração natural.

---

## 4. Comunicação entre Microsserviços e mTLS

Em arquiteturas distribuídas:
- Comunicações internas entre microsserviços devem empregar criptografia mútua (**mTLS - Mutual TLS**), garantindo autenticação mútua de nós sem tráfego em texto claro na rede interna.
- Requisições internas de serviço para serviço devem propagar contexto de rastreabilidade distribuída (`traceparent`, `correlation_id`).

---

## 5. Validação Rígida de Schema (Contratos de API)

Todo endpoint de entrada deve validar a carga útil contra um contrato de dados formal:
- Em ecossistemas TypeScript/Node: Validar payloads via schemas tipados (ex.: Zod).
- Em ecossistemas Python: Validar modelos Pydantic com modo restritivo (`extra = 'forbid'`).
- Requisições que contenham propriedades não declaradas no schema devem ser rejeitadas com status HTTP `422 Unprocessable Entity` ou `400 Bad Request`.
