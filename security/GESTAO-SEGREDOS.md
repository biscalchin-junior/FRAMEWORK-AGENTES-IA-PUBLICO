# Gestão de Segredos e Credenciais

**Versão:** 2.0.0  
**Área:** Segurança e Defesa em Profundidade (`security/`)  
**Status:** Vigente  
**Classificação de Risco:** R4  

---

## 1. Princípio de Zero Segredos em Código (*Zero-Hardcoding*)

Nenhuma credencial, token de acesso, chave de API, certificado privado, string de conexão de banco de dados ou senha pode ser gravada diretamente em arquivos de código-fonte, scripts, documentação, templates ou histórico de controle de versão (Git).

Toda credencial exposta no repositório — mesmo que privado ou em branch temporária — deve ser tratada como **definitivamente comprometida** e sujeita a revogação e rotação imediatas.

---

## 2. Tipos de Segredos Monitorados

1. **Tokens de Provedores de IA:** Chaves de API (`OPENAI_API_KEY`, `ANTHROPIC_API_KEY`, `GEMINI_API_KEY`).
2. **Credenciais de Bancos de Dados:** Strings de conexão contendo usuário e senha (`DATABASE_URL=postgres://user:pass@host/db`).
3. **Chaves Criptográficas Privadas:** Arquivos `.pem`, `.key`, `.pfx`, `.pkcs12`, chaves SSH (`id_rsa`, `id_ed25519`), chaves PGP.
4. **Tokens de Nuvem e CI/CD:** `AWS_SECRET_ACCESS_KEY`, `GOOGLE_APPLICATION_CREDENTIALS`, `GITHUB_TOKEN`, e arquivos como `credentials.json`, `service-account.json`, `secret.txt`.
5. **Segredos de Aplicação:** `JWT_SECRET`, cookies de sessão, chaves de webhook do Stripe/MercadoPago.
6. **Bancos Locais e Backups:** `*.sqlite`, `*.db`, `*.dump`, `*.sql.gz`, `*.bak` (podem conter dados reais de pessoas).

Todos os tipos acima devem constar no `.gitignore` do repositório.

---

## 3. Gestão por Ambiente

### 3.1 Ambiente Local de Desenvolvimento
- Utilizar exclusivamente arquivos `.env` locais, os quais **devem constar compulsoriamente no `.gitignore`**.
- O repositório deve fornecer apenas um modelo neutro sem valores reais: `.env.example` contendo apenas os nomes das chaves e descrições dos formatos esperados.
- É expressamente proibido commitar arquivos `.env`, `.env.local`, `.env.production` ou backups como `.env.bak`.

### 3.2 Ambiente de CI/CD e Produção
- Injetar segredos exclusivamente por meio de segredos criptografados da plataforma (GitHub Actions Secrets, GitLab CI Variables) ou soluções especializadas de gerenciamento de segredos:
  - AWS Secrets Manager / Parameter Store
  - HashiCorp Vault
  - Google Cloud Secret Manager
  - Azure Key Vault
  - Doppler / Infisical
- Chaves em produção devem ter escopo estritamente restrito e tempo de expiração curto (tokens efêmeros quando disponíveis).

---

## 4. Salvaguardas Obrigatórias para os Agentes de IA

1. **Proibição de Exibição:** O agente nunca deve imprimir chaves de API ou senhas reais nas respostas de texto, artefatos ou resumos para o usuário.
2. **Proibição de Leitura de `.env`:** O agente não deve abrir nem concatenar o conteúdo de arquivos `.env` locais no contexto de prompts, salvo verificação estrita de nomes de chaves sem expor os valores.
3. **Mascaramento em Logs de Ferramentas:** Caso um comando gere saída contendo credenciais conhecidas, os valores devem ser substituídos por `***REDACTED***` ou `[RESTRITO]`.
4. **Verificação Pré-Commit:** Antes de sugerir ou executar qualquer commit, o agente deve verificar se arquivos sensíveis ou padrões de chaves foram acidentalmente incluídos no `git status`.
5. **Bloqueio na Ferramenta (*Deny List*):** Onde a ferramenta suportar permissões explícitas (ex.: `.claude/settings.json`, sandbox do Antigravity), os caminhos da Seção 2 devem ser bloqueados por negação de acesso. Se a ferramenta pedir permissão para ler um desses arquivos, o agente **recusa a leitura** e orienta o usuário a manter o segredo protegido.

---

## 5. Ferramental de Varredura Automatizada (*Secret Scanning*)

Projetos gerenciados sob este framework devem integrar ferramentas de detecção precoce:

| Ferramenta | Aplicação | Momento de Execução |
| :--- | :--- | :--- |
| **Gitleaks** | Varredura de segredos via regex e entropia | Pré-commit (git hook) e CI pipeline |
| **Detect-secrets** | Baseline de segredos corporativos | Pipeline de validação estática |
| **GitHub Secret Scanning** | Varredura no remote do repositório | Automático na plataforma |

---

## 6. Procedimento de Emergência em Caso de Vazamento

Caso uma credencial seja exposta inadvertidamente no repositório ou nos logs:

```
[ DETECÇÃO DE VAZAMENTO ]
         │
         ▼
 1. Revogação Imediata (No provedor: invalidar chave/token)
         │
         ▼
 2. Rotação (Emitir nova credencial e atualizar Vault/Secrets)
         │
         ▼
 3. Expurgar do Histórico Git (git-filter-repo ou BFG Repo-Cleaner)
         │
         ▼
 4. Auditoria de Acessos (Verificar logs do provedor durante a janela de exposição)
         │
         ▼
 5. Registro de Incidente (Preencher security/RESPOSTA-INCIDENTES.md)
```

> **Atenção:** Apenas fazer um novo commit excluindo o arquivo NÃO resolve o vazamento, pois a credencial permanece acessível no histórico do Git. A revogação na origem é a única medida eficaz.
