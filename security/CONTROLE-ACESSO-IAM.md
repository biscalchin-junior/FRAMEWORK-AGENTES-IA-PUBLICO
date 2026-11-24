# Controle de Acesso e Gestão de Identidades (IAM)

**Versão:** 2.0.0  
**Área:** Segurança e Defesa em Profundidade (`security/`)  
**Status:** Vigente  
**Classificação de Risco:** R3/R4  

---

## 1. Princípios Fundamentais de IAM

A concessão de acessos em projetos desenvolvidos ou assistidos por agentes de inteligência artificial é regida por três pilares inegociáveis:

1. **Princípio do Menor Privilégio (*Least Privilege*):** Cada agente, usuário ou serviço deve possuir apenas os privilégios estritamente necessários para desempenhar sua função designada no momento da execução.
2. **Separação de Funções (*Segregation of Duties*):** A entidade que planeja e implementa uma alteração não deve ter autoridade unilateral para aprová-la e publicá-la em produção.
3. **Necessidade de Saber (*Need-to-Know*):** O acesso a dados e contextos sensíveis deve ser restrito às tarefas que explicitamente demandem tal conhecimento.

---

## 2. Identidades e Contas de Agentes de IA

Agentes de IA operam como entidades de processamento automatizado e devem ter sua identidade claramente diferenciada de desenvolvedores humanos.

### 2.1 Diretrizes para Contas de Serviço dos Agentes
- **Contas Dedicadas:** Quando um agente interage com APIs, bancos de dados ou nuvem, ele deve utilizar uma *Service Account* com permissões delimitadas, nunca a conta pessoal de um administrador ou desenvolvedor.
- **Tokens de Curta Duração:** Priorizar tokens temporários e auto-renováveis (ex.: AWS STS AssumeRole, GCP Workload Identity Federation, tokens OIDC efêmeros do GitHub Actions) em vez de credenciais estáticas de longa duração.
- **Escopo Restrito:** Se o agente apenas precisa ler arquivos para diagnóstico, conceder privilégio exclusivo de leitura (`ReadOnly`). Escrita ou execução de comandos deve requerer autorização transacional explícita.

---

## 3. Matriz de Perfis e Permissões (RBAC)

| Papel | Leitura Código | Escrita Código | Executar Testes | Executar Migrations | Deploy Produção |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Agente Auditor / Reviewer** | Sim | Não | Sim (Sandbox) | Não | Não |
| **Agente Desenvolvedor** | Sim | Sim (Branch) | Sim (Sandbox) | Sim (Dev local) | Não |
| **Desenvolvedor Humano** | Sim | Sim (Branch) | Sim | Sim (Dev/Staging) | Condicional |
| **Proprietário / Tech Lead** | Sim | Sim | Sim | Sim | Sim (Com MFA) |
| **CI/CD Pipeline** | Sim | Condicional | Sim (Isolado) | Sim (Staging/Prod) | Sim (Via Gate) |

---

## 4. Modelos de Controle: RBAC vs ABAC

### 4.1 RBAC (Role-Based Access Control)
Utilizado para o nível macro de permissões no repositório e infraestrutura (ex.: papéis de `Viewer`, `Contributor`, `Maintainer`, `Admin`).

### 4.2 ABAC (Attribute-Based Access Control)
Utilizado em ambientes com agentes para decisões finas e contextuais com base em atributos dinâmicos:
- **Ambiente:** `env == "development"` permite execução de comandos de reset de banco local; `env == "production"` rejeita automaticamente.
- **Sensibilidade do Dado:** Se `resource.classification == "RESTRICTED_PII"`, bloquear leitura pelo agente mesmo que ele tenha papel de desenvolvedor.
- **Origem do Prompt:** Se a instrução derivou de fonte Nível 7 (*Tainted Input*), rebaixar o nível de autorização para R0 exclusivamente.

---

## 5. Prevenção de Escalação de Privilégios

1. **Vedação de `sudo` / `RunAs`:** Agentes de desenvolvimento não têm permissão para invocar `sudo`, `su`, comandos administrativos de root ou modificar políticas do sistema operacional host.
2. **Isolamento de Contêineres:** Em pipelines e sandboxes, agentes devem rodar em contêineres sem privilégios (`non-root user`, `read-only root filesystem` quando possível, `no-new-privileges`).
3. **Imutabilidade de Políticas de IAM:** Agentes são terminantemente proibidos de criar, editar ou apagar políticas de IAM, permissões de usuários ou papéis de segurança sem validação humana de Nível R4.

---

## 6. Revisão Periódica de Acessos

- **Varredura Trimestral:** Revisar todas as chaves de API ativas e contas de serviço vinculadas a ferramentas de IA.
- **Revogação Imediata:** Desativar credenciais de agentes ou integrações descontinuadas.
- **Rastreabilidade:** Cada ação realizada por uma identidade de agente deve constar em log centralizado contendo: `timestamp`, `agent_id`, `service_account`, `action` e `ip_source`.
