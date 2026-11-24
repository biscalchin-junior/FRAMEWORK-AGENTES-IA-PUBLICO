# Segurança de Aplicações (AppSec) e OWASP Top 10

**Versão:** 2.0.0  
**Área:** Segurança e Defesa em Profundidade (`security/`)  
**Status:** Vigente  
**Classificação de Risco:** R3/R4  

---

## 1. Diretriz Geral de Codificação Segura

Todo código de software concebido, sugerido ou refatorado por agentes de inteligência artificial deve seguir rigorosamente as melhores práticas de **Segurança de Aplicações (AppSec)**.

O agente é proibido de produzir soluções rápidas que introduzam vulnerabilidades para contornar erros ou atingir objetivos temporários. A segurança é um requisito funcional de primeira classe, não uma etapa posterior.

---

## 2. Mitigação do OWASP Top 10

| ID OWASP | Vulnerabilidade | Risco | Diretriz Obrigatória de Mitigação |
| :--- | :--- | :---: | :--- |
| **A01:2021** | **Broken Access Control** | R3 | Toda rota e endpoint deve validar autenticação e autorização no servidor (nunca confiar apenas em checagens de frontend). Implementar RBAC consistente. |
| **A02:2021** | **Cryptographic Failures** | R4 | Utilizar cifras e funções de hash modernas (Argon2id/bcrypt para senhas; AES-256-GCM para dados em repouso; TLS 1.3 em trânsito). Proibido MD5, SHA1 e DES. |
| **A03:2021** | **Injection** (SQL, NoSQL, OS) | R4 | Uso estrito de consultas parametrizadas (*Prepared Statements*) ou ORMs tipados. **Proibida interpolação ou concatenação de strings em comandos e queries.** |
| **A04:2021** | **Insecure Design** | R3 | Aplicação de modelagem de ameaças e *defense-in-depth*. Falhar de forma segura (*fail-closed*). |
| **A05:2021** | **Security Misconfiguration** | R3 | Desativar páginas padrão, desativar debug/stack traces em ambientes de produção, remover contas padrão e configurar headers de segurança HTTP. |
| **A06:2021** | **Vulnerable & Outdated Components** | R3 | Manter dependências auditadas (`npm audit`, `pip-audit`, Dependabot). Nunca ignorar vulnerabilidades críticas conhecidas (CVEs). |
| **A07:2021** | **Identification & Auth Failures** | R4 | Proteção contra força bruta (rate limiting), MFA para contas administrativas, invalidação segura de sessões no logout e uso de cookies `HttpOnly`, `Secure` e `SameSite=Lax/Strict`. |
| **A08:2021** | **Software & Data Integrity Failures** | R4 | Verificação de assinaturas digitais e checksums em pacotes, pipelines protegidos contra adulteração e rejeição de deserialização insegura. |
| **A09:2021** | **Logging & Monitoring Failures** | R2 | Registro de auditoria para eventos de login, falhas de autenticação, mudanças de privilégio e transações de alto valor. Proibido mascarar falhas silenciosamente. |
| **A10:2021** | **SSRF (Server-Side Request Forgery)** | R4 | Validar e sanitizar qualquer URL fornecida pelo usuário antes de realizar requisições no servidor; bloquear chamadas para endereços de loopback (`127.0.0.1`, `localhost`) e metadados de nuvem (`169.254.169.254`). |

---

## 3. Sanitização de Entrada e Codificação de Saída

### 3.1 Sanitização de Entrada (*Input Validation*)
- **Lista Positiva (*Allowlist*):** Sempre validar se a entrada corresponde a um padrão aceito (formato, tamanho, tipo de dado e caracteres permitidos). Rejeitar por padrão o que não for explicitamente permitido.
- **Validação de Tipos Fortes:** Utilizar bibliotecas de validação de schema (ex.: Zod, Joi, Pydantic, Bean Validation) nas bordas do sistema (controllers, webhooks, filas).

### 3.2 Codificação de Saída (*Output Encoding*)
- **Prevenção de XSS (Cross-Site Scripting):** Codificar contextualmente todo dado renderizado em interfaces web (HTML, atributos HTML, JavaScript, CSS).
- Utilizar frameworks modernos que realizem escaping automático (ex.: React, Angular, Vue, templates seguros) e evitar funções inseguras como `dangerouslySetInnerHTML`, `innerHTML` ou `v-html`.

---

## 4. Cabeçalhos HTTP de Segurança

Toda aplicação web ou API deve configurar os seguintes cabeçalhos de segurança na camada de resposta:

```http
Strict-Transport-Security: max-age=63072000; includeSubDomains; preload
X-Content-Type-Options: nosniff
X-Frame-Options: DENY
Referrer-Policy: strict-origin-when-cross-origin
Content-Security-Policy: default-src 'self'; script-src 'self'; object-src 'none'; frame-ancestors 'none';
Permissions-Policy: geolocation=(), microphone=(), camera=()
```

---

## 5. Proteção contra CSRF

- Para aplicações baseadas em sessão e cookies, exigir tokens anti-CSRF aleatórios e criptograficamente seguros em todas as requisições de modificação de estado (POST, PUT, DELETE, PATCH).
- Configurar o atributo `SameSite=Lax` ou `SameSite=Strict` em todos os cookies de autenticação.
- Para APIs stateless que utilizam cabeçalho `Authorization: Bearer <JWT>`, o risco de CSRF é mitigado por padrão, desde que o token não seja armazenado em cookies sem proteção adequada.
