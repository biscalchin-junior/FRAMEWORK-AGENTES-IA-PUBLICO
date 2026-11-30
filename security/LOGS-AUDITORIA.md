# Logs de Auditoria e Rastreabilidade de Eventos

**Versão:** 2.0.0  
**Área:** Segurança e Defesa em Profundidade (`security/`)  
**Status:** Vigente  
**Classificação de Risco:** R2/R3  

---

## 1. Princípios de Auditoria e Observabilidade de Segurança

A geração e preservação de registros de auditoria (*audit logs*) é indispensável para detectar incidentes precocemente, permitir resposta rápida e garantir a não-repudiação das ações realizadas por usuários humanos e agentes automatizados.

Todo sistema desenvolvido sob este framework deve gerar logs estruturados, imutáveis e centralizados.

---

## 2. Eventos de Auditoria Obrigatórios

Os seguintes eventos devem ser compulsoriamente registrados com nível de severidade adequado:

| Categoria | Eventos Obrigatórios | Dados Mínimos a Coletar |
| :--- | :--- | :--- |
| **Autenticação** | Login com sucesso, falha de login, logout, solicitação de reset de senha, falha de MFA. | `timestamp`, `ip_address`, `user_agent`, `username`, `status`, `failure_reason`. |
| **Autorização** | Acesso negado (HTTP 401/403), tentativa de acesso a recurso de outro usuário (BOLA). | `actor_id`, `requested_resource`, `action`, `required_permission`, `result`. |
| **Ações de Agentes de IA** | Invocação de ferramentas (*tool calls*), comandos shell executados, migrações disparadas. | `session_id`, `agent_role`, `tool_name`, `sanitized_parameters`, `human_authorized`. |
| **Gestão de Identidade** | Criação/remoção de contas, alteração de permissões e concessão de papéis de admin. | `performed_by`, `target_account`, `role_changed`, `timestamp`, `justification`. |
| **Sessões Assistidas** | Qualquer ação de administrador global ou suporte técnico sobre dados de um cliente ou tenant (inclusive atuar "em nome de" um usuário). | `operator_id`, `target_tenant`, `ip_address`, `timestamp`, `justification`. |
| **Operações Críticas** | Modificação de configurações de segurança, transações financeiras, exportação em massa de dados. | `transaction_id`, `actor_id`, `amount/volume`, `entity_id`, `signature`. |

---

## 3. Dados Terminantemente Proibidos em Logs (*Anti-Logging Policy*)

O agente e as aplicações são expressamente proibidos de gravar em logs de qualquer nível (mesmo `DEBUG`):
1. **Credenciais e Segredos:** Senhas em texto claro, hashes de senha, chaves de API, segredos de JWT, chaves privadas SSH, tokens de autenticação Bearer.
2. **Dados Financeiros:** Números completos de cartão de crédito (PAN), código de segurança (CVV/CVC), dados de contas bancárias.
3. **PII Sensível em Texto Claro:** CPF, dados médicos, biometria e endereços residenciais sem mascaramento prévio.

### Padrão de Mascaramento Obrigatório:
- E-mails: `jo***@dominio.com`
- CPFs: `***.***.123-**`
- Cartões: `**** **** **** 1234`
- Tokens: `Bearer eyJhbG...[REDACTED]`

---

## 4. Estrutura Padrão de Log em JSON

Todos os logs de aplicação devem ser emitidos no formato JSON estruturado em linha única (*newline-delimited JSON*), facilitando ingestão e análise automatizada:

```json
{
  "timestamp": "2026-11-11T23:00:00.000Z",
  "level": "WARN",
  "service": "orders-api",
  "environment": "production",
  "trace_id": "4bf92f3577b34da6a3ce929d0e0e4736",
  "span_id": "00f067aa0ba902b7",
  "event_type": "ACCESS_DENIED",
  "actor": {
    "type": "agent",
    "id": "agent-reviewer-01",
    "session_id": "sess-9a8b7c"
  },
  "resource": {
    "type": "database_table",
    "name": "payment_transactions",
    "action": "DROP"
  },
  "message": "Operação destrutiva bloqueada pelas políticas de governança do framework.",
  "metadata": {
    "risk_level": "R4",
    "blocked_by": "core/AUTONOMIA-E-AUTORIZACOES.md"
  }
}
```

---

## 5. Imutabilidade e Retenção Centralizada

1. **Destino Externo e Centralizado:** Logs não devem residir apenas no sistema de arquivos local do contêiner ou servidor. Eles devem ser enviados imediatamente para solução centralizada de agregação (ex.: CloudWatch Logs, Datadog, Grafana Loki, OpenSearch).
2. **Imutabilidade e Proteção contra Adulteração:** Configurar políticas de armazenamento *Write Once, Read Many* (WORM) ou *Object Lock* nos buckets de armazenamento de logs de segurança, impedindo que um atacante que comprometa a aplicação apague seus próprios rastros.
3. **Período de Retenção:**
   - Logs operacionais comuns: mínimo 30 a 90 dias.
   - Logs de auditoria de segurança e acessos críticos: retenção mínima de 12 a 24 meses (ou conforme exigência setorial/regulamentar da LGPD/BACEN/PCI-DSS).
