# Segurança em Bancos de Dados (DBSec)

**Versão:** 2.0.0  
**Área:** Segurança e Defesa em Profundidade (`security/`)  
**Status:** Vigente  
**Classificação de Risco:** R3/R4  

---

## 1. Princípios de Proteção de Dados Persistidos

O banco de dados é o repositório central de valor e integridade de qualquer sistema. Toda manipulação, modelagem ou consulta estruturada gerada por agentes de inteligência artificial deve garantir confidencialidade, integridade e disponibilidade.

---

## 2. Prevenção Absoluta contra SQL Injection

> **Regra Pétrea R06 (`../core/PRINCIPIOS.md`):** Consultas ao banco de dados devem utilizar exclusivamente consultas parametrizadas (*Prepared Statements*) ou métodos seguros de ORMs tipados. Concatenação ou interpolação de strings em SQL é terminantemente proibida.

### Padrão Incorreto (Vulnerável):
```typescript
// PROIBIDO: Interpolação direta vulnerável a SQL Injection
const query = `SELECT * FROM users WHERE email = '${userEmail}' AND status = 'ACTIVE'`;
await db.query(query);
```

### Padrão Correto (Parametrizado):
```typescript
// CORRETO: Parâmetros vinculados de forma segura pelo driver
const query = `SELECT id, name, email, role FROM users WHERE email = $1 AND status = $2`;
await db.query(query, [userEmail, 'ACTIVE']);
```

---

## 3. Segregação de Usuários e Menor Privilégio

O sistema deve operar com usuários de banco de dados segregados por propósito operacional:

| Usuário / Role | Permissões Permitidas | Operações Bloqueadas | Onde Usado |
| :--- | :--- | :--- | :--- |
| **`app_user`** | `SELECT`, `INSERT`, `UPDATE`, `DELETE` nas tabelas de negócio. | `DROP`, `ALTER`, `CREATE`, `TRUNCATE`, concessão de acessos. | Aplicação em produção / API. |
| **`migration_user`** | `CREATE`, `ALTER`, `ADD CONSTRAINT`, índices. | Acesso direto a partir do tráfego web comum. | Pipelines de CI/CD de migração controlada. |
| **`readonly_user`** | Exclusivamente `SELECT`. | Qualquer escrita ou alteração estrutural. | Relatórios, dashboards e ferramentas de BI. |
| **`admin / superuser`** | Gestão de infraestrutura e backups. | Uso diário pela aplicação web. | Operações de manutenção emergencial com MFA. |

---

## 4. Segurança Multi-Tenant e Row-Level Security (RLS)

Em aplicações multi-inquilino (*multi-tenant*), a filtragem por `tenant_id` não deve depender exclusivamente da boa vontade da camada de aplicação:

1. **Row-Level Security (RLS) no SGBD:** Em bancos como PostgreSQL, ativar RLS nativo para garantir que a própria engine do banco bloqueie a visualização ou alteração de dados pertencentes a outro inquilino:
   ```sql
   ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
   CREATE POLICY tenant_isolation_policy ON orders
       FOR ALL
       USING (tenant_id = current_setting('app.current_tenant_id', true));
   ```
2. **Contexto de Sessão Seguro:** Configurar o identificador do inquilino em transação segura no início de cada requisição do pool de conexões.

---

## 5. Criptografia em Trânsito e em Repouso

- **Em Trânsito:** Exigir conexões criptografadas com TLS 1.2+ (`sslmode=require` ou `sslmode=verify-full`). Rejeitar conexões em texto claro entre a aplicação e o banco.
- **Em Repouso (*Transparent Data Encryption - TDE*):** Volumes de armazenamento, réplicas e snapshots de banco devem possuir criptografia em repouso ativada por padrão com chaves gerenciadas por KMS.
- **Criptografia em Nível de Coluna (*Field-Level Encryption*):** Dados ultra-sensíveis (ex.: tokens de terceiros, chaves privadas) devem ser criptografados na aplicação antes da gravação no banco, utilizando algoritmo autenticado como AES-256-GCM.

---

## 6. Governança de Migrações e Operações Destrutivas

1. **Vedação de `DROP` Autônomo:** Agentes de IA são proibidos de sugerir ou executar migrações contendo comandos `DROP DATABASE`, `DROP TABLE` ou `TRUNCATE` em ambientes compartilhados sem autorização formal e plano de rollback testado.
2. **Migrações Não-Bloqueantes (*Zero-Downtime*):** Estruturar migrações em etapas progressivas:
   - Adicionar nova coluna como opcional (`NULLable`).
   - Atualizar a aplicação para escrever em ambas as colunas.
   - Popular dados retroativos em lotes.
   - Atualizar a aplicação para ler da nova coluna.
   - Remover a coluna antiga somente em release posterior.
3. **Estratégia de Recuperação Proporcional ao Risco:** Toda migration que altera esquema deve possuir estratégia de recuperação explícita e testada, alinhada a [`engineering/PADROES-BANCO-DADOS.md`](../engineering/PADROES-BANCO-DADOS.md): *rollback* validado quando tecnicamente seguro sem perda de dados; ou *forward recovery*, compatibilidade entre versões, backup/restore verificado e plano de contingência quando a reversão automática for inviável ou destrutiva.
