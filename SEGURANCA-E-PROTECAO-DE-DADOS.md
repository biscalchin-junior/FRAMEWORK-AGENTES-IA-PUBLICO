# POLÍTICA DE SEGURANÇA E PROTEÇÃO DE DADOS PARA AGENTES DE IA

> **Status:** Norma de Segurança Inviolável  
> **Aplicação:** Todos os agentes de IA, comandos de terminal, manipulação de arquivos e revisões de código.

---

## 1. Princípios Gerais de Segurança

Os agentes de inteligência artificial operam com acesso a terminais e sistemas de arquivos locais. Essa capacidade traz responsabilidade crítica quanto à custódia de dados, credenciais e integridade de sistemas.

> [!CAUTION]
> **Tolerância Zero para Vazamento de Credenciais e Corrupção de Dados.**  
> O agente que expõe um segredo em texto claro ou comita dados sensíveis compromete irremediavelmente a segurança de toda a aplicação e de seus usuários finais.

---

## 2. Proteção de Segredos e Credenciais

### 2.1. Regra das Variáveis de Ambiente
- Toda chave de API, segredo de JWT, senha de banco de dados, certificado ou token de autenticação deve ser gerenciado exclusivamente através de variáveis de ambiente do sistema operacional ou gerenciadores de segredos (*secret managers*).
- **Proibição Absoluta de Hardcoding:** É terminantemente proibido inserir senhas, chaves privadas ou tokens literais dentro do código-fonte, scripts de seed ou testes.

### 2.2. Arquivos Estritamente Proibidos de Exibição e Commit
O agente nunca deve ler na íntegra, exibir no chat, logar ou adicionar ao Git os seguintes arquivos:
- Arquivos `.env`, `.env.local`, `.env.production`, `.env.ambientes` ou qualquer variação contendo valores reais.
- Arquivos com extensões `.pem`, `.key`, `.pfx`, `.pkcs12`, `id_rsa`, `id_ed25519`.
- Arquivos nomeados como `SECRETS_KEY`, `secret.txt`, `credentials.json`, `service-account.json`.
- Arquivos de banco de dados locais e backups: `*.sqlite`, `*.db`, `*.dump`, `*.sql.gz`, `*.bak`.

### 2.3. Bloqueio em Nível de Ferramenta
- O arquivo `.gitignore` do repositório deve obrigatoriamente ignorar todos os arquivos acima.
- Em ambientes que suportam permissões explícitas (como o `.claude/settings.json` ou sandbox do Antigravity), esses caminhos devem ser bloqueados por negação de acesso (*deny list*).
- Se uma ferramenta de sandbox solicitar permissão para ler um arquivo contendo segredos, o agente deve **recusar a leitura** e instruir o usuário a manter o segredo protegido.

---

## 3. Isolamento de Dados e Multi-Tenancy

Em aplicações multiusuário ou SaaS multi-tenant:
1. **Filtro Obrigatório de Tenant em Todas as Rotas:** Nenhuma consulta ao banco de dados (`SELECT`, `UPDATE`, `DELETE`) pode rodar sem a cláusula estrita de escopo de tenant (ex: `WHERE tenant_id = current_tenant_id` ou via Row-Level Security no PostgreSQL).
2. **Prevenção de IDOR (Insecure Direct Object References):** Nunca confie apenas no ID do recurso vindo da URL (ex: `/api/pedidos/123`). O backend deve validar se o recurso `123` pertence ao tenant autenticado na sessão.
3. **Sessões Assistidas com Trilha de Auditoria:** Qualquer ação executada por administradores globais ou suporte técnico deve gerar um registro de log imutável contendo o ID do operador, IP, data/hora e justificativa.

---

## 4. Diretrizes de Código Seguro (OWASP Top 10)

Todo código gerado ou refatorado por agentes deve seguir estas defesas fundamentais:

### 4.1. Injeção de Código e SQL (SQL Injection)
- Proibido concatenar strings diretamente dentro de consultas SQL.
- Utilizar obrigatoriamente ORMs tipados (como Drizzle, Prisma) ou consultas parametrizadas com *prepared statements*.

### 4.2. Autenticação e Gestão de Sessões
- Senhas devem ser armazenadas utilizando algoritmos modernos de derivação de chave com salt (Argon2id ou bcrypt com fator de custo adequado).
- Cookies de sessão devem possuir flags `HttpOnly`, `SameSite=Lax` (ou `Strict`) e `Secure` (em produção).
- Proteger rotas de autenticação contra força bruta por meio de limitação de taxa (*rate limiting*).

### 4.3. Sanitização e Prevenção de XSS (Cross-Site Scripting)
- Nunca renderizar HTML não sanitizado no frontend (evitar `dangerouslySetInnerHTML` ou equivalentes sem bibliotecas de sanitização como DOMPurify).
- Validar e tipar estritamente todas as entradas de dados na borda da API utilizando schemas (ex: Zod, Valibot).

### 4.4. Operações Financeiras e Transacionais
- Cálculos de valores monetários nunca devem usar tipos de ponto flutuante binário comum (`float`/`double`), que geram imprecisões de arredondamento. Utilizar inteiros em centavos ou tipos decimais de precisão fixa (`numeric`/`decimal`).
- Ações críticas (pagamentos, transferências, estornos, emissão de notas) devem possuir **chaves de idempotência** para evitar duplicação em caso de reexecução de requisições.

---

## 5. Blindagem de Comandos de Terminal

- **Proibição de Comandos Destrutivos:** Nunca rodar comandos como `rm -rf /`, exclusão em massa de diretórios de sistema ou formatação de discos.
- **Isolamento de Sandbox:** Sempre tentar rodar comandos no modo padrão sandboxed do Antigravity. O modo Bypass Sandbox só é permitido pontualmente quando há estrita necessidade de rede externa ou comandos específicos de instalação.
- **Sanitização de Saídas de Comandos:** Se o output de um comando contiver inadvertidamente uma chave ou token, o agente deve omitir o valor ao transcrever para o chat ou relatórios.
