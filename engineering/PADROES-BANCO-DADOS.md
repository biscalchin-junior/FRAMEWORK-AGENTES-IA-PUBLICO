# Padrões de Projeto e Modelagem de Banco de Dados

**Versão:** 2.0.0  
**Área:** Engenharia e Qualidade (`engineering/`)  
**Status:** Vigente  
**Classificação de Risco:** R3/R4  

---

## 1. Princípios de Modelagem de Dados

A base de dados é o repositório persistente mais duradouro de um sistema. Mudanças no modelo de dados são caras e arriscadas após a entrada em produção.

Agentes de IA e arquitetos devem estruturar esquemas que garantam **integridade referencial, consistência transacional e desempenho previsível** sob carga.

---

## 2. Padrões de Modelagem Relacional (OLTP)

### 2.1 Normalização e Denormalização Consciente
- **Linha de Base na 3ª Forma Normal (3NF):** A modelagem na 3NF constitui uma linha de base comum para sistemas transacionais (OLTP) visando reduzir redundâncias e anomalias de atualização, inserção e deleção, estando sua aplicação sujeita às características do domínio e aos requisitos específicos de consulta e desempenho.
- **Denormalização Deliberada:** Permitida quando justificada por necessidades reais de leitura ou desempenho, devendo ser documentada em ADR (nos casos de impacto estrutural) com avaliação de plano de execução/profiling e estratégia clara de consistência dos dados.

### 2.2 Chaves Primárias (PK) e Identificadores Únicos
- **Padrão Recomendado para Indexação Ordenável:** Utilizar identificadores universalmente únicos ordenáveis por tempo: **UUIDv7** ou **ULID**.
  - *Vantagens Técnicas:* Reduzem a enumeração sequencial trivial típica de inteiros auto-incrementais (`id: 1, 2, 3...`) e favorecem a localidade temporal de inserção em índices B-Tree (mitigando a fragmentação de páginas observada no `UUIDv4` totalmente aleatório).
  - *Ressalva de Privacidade Temporal:* Tanto o `UUIDv7` quanto o `ULID` **não eliminam a previsibilidade temporal**, pois expõem informação do instante de criação do registro (incluindo um prefixo de timestamp de 48 bits em milissegundos). Quando a ocultação do momento exato de criação for um requisito relevante de privacidade ou negócio, deve-se considerar o uso de **`UUIDv4`** (gerado por CSPRNG) na exposição externa.
  - *Identificadores Não São Controle de Acesso:* Nenhum formato de identificador (`UUIDv7`, `ULID` ou `UUIDv4`) constitui mecanismo de autorização. A proteção contra acesso indevido ou enumeração de objetos (BOLA/IDOR) exige validação estrita de permissão e propriedade no servidor em cada requisição, conforme definido em [`../security/APISEC.md`](../security/APISEC.md).
- **Chaves Artificiais vs Chaves Naturais:** Sempre utilizar chaves primárias sub-rogadas (*surrogate keys*). Documentos fiscais ou dados de usuários (como CPF ou e-mail) devem ser modelados como restrições únicas (`UNIQUE INDEX`), nunca como chave primária física da tabela.

### 2.3 Integridade Referencial e Estratégia de Deleção
- **Política de Integridade Referencial (`ON DELETE RESTRICT` e Distinção para `NO ACTION`):**
  - O uso de **`ON DELETE RESTRICT`** é recomendado como opção conservadora para entidades críticas de negócio (ex.: clientes, pedidos, faturas), prevenindo que a remoção acidental de um registro pai destrua em cascata (`CASCADE`) históricos dependentes.
  - **Distinção Técnica entre `RESTRICT` e `NO ACTION`:** Embora ambos impeçam a exclusão de registros pai referenciados por chaves estrangeiras, eles **não são necessariamente idênticos em todos os SGBDs**. Em bancos de dados que suportam restrições adiáveis (*deferrable constraints*, como o PostgreSQL e o padrão SQL), `NO ACTION` permite que a verificação de integridade referencial seja adiada (por exemplo, para o final da instrução ou da transação via `DEFERRABLE INITIALLY DEFERRED`), enquanto `RESTRICT` impõe verificação imediata e não pode ser adiada. A escolha entre `RESTRICT`, `NO ACTION` ou outras ações referenciais deve considerar o comportamento específico do SGBD, o domínio e o ciclo de vida das entidades.
- **Exclusão Lógica (*Soft Delete*) vs Exclusão Física (*Hard Delete*) e Conformidade Legal:**
  - **Contextualização do *Soft Delete*:** O uso de exclusão lógica (`deleted_at TIMESTAMP WITH TIME ZONE NULL`) deve ser avaliado conforme requisitos de auditoria, rastreabilidade histórica, integridade referencial e retenção regulatória (ex.: registros contábeis, financeiros e contratuais).
  - **Limites Legais e Privacidade (LGPD/GDPR):** A exclusão lógica **jamais pode substituir obrigações legais de eliminação definitiva ou anonimização irreversível de dados pessoais** quando aplicáveis (conforme [`../security/PRIVACIDADE-LGPD.md`](../security/PRIVACIDADE-LGPD.md)). Dados transitórios (tokens de sessão expirados, códigos temporários) e dados pessoais sujeitos a descarte obrigatório devem passar por exclusão física segura (*Hard Delete*) ou anonimização.

---

## 3. Estratégia de Indexação Eficiente

1. **Índices Compostos e Ordem das Colunas (*Leftmost Prefix*):**
   - Em índices B-Tree compostos como `INDEX idx_pedidos (cliente_id, status, created_at)`, a ordem das colunas influencia diretamente a eficiência de busca: consultas que filtram a partir do prefixo inicial (`cliente_id`) aproveitam a ordenação primária da árvore de forma direta.
   - Consultas que não filtram pela primeira coluna não realizam necessariamente uma varredura sequencial completa da tabela (*Seq Scan*): a utilização ou não do índice (por exemplo, via *Index Skip Scan*, *Index-Only Scan* ou combinação de múltiplos índices) **depende do SGBD, da estrutura do índice, do otimizador/plano de execução, da seletividade dos predicados e das características da consulta**, devendo ser verificada empiricamente via plano de execução (`EXPLAIN`).
2. **Índices Parciais (*Partial Indexes*):**
   - Utilizar índices filtrados para acelerar consultas em subconjuntos específicos de dados (ex.: indexar apenas pedidos pendentes de processamento):
     ```sql
     CREATE INDEX idx_pedidos_pendentes ON pedidos (created_at) WHERE status = 'PENDING';
     ```
3. **Custo de Escrita (*Write Amplification*):**
   - Cada índice adicional acelera consultas `SELECT`, mas onera todas as operações de `INSERT`, `UPDATE` e `DELETE`. Tabelas de escrita intensa devem manter apenas os índices estritamente necessários.

---

## 4. Governança de Migrações de Esquema (Migrations)

1. **Reversibilidade, Recuperação e Segurança de Dados:**
   - Sempre que a alteração de esquema for semanticamente reversível sem perda de informação (ex.: adição de novas tabelas, views ou índices), a migração deve prover script de reversão (`down`) validado.
   - Reconhece-se, contudo, que **nem toda migração é reversível sem perda de dados** (como na fase final de remoção de colunas obsoletas ou em transformações destrutivas). Nesses casos, **não se impõe um ciclo mecânico `up -> down -> up` que cause perda ou corrupção silenciosa**: exige-se estratégia segura de recuperação baseada em compatibilidade entre versões (*forward recovery*), backup/snapshot prévio verificado e procedimento de rollback/contingência adequado à natureza da operação (em harmonia com [`../security/DBSEC.md`](../security/DBSEC.md) e [`../security/BACKUP-RECOVERY.md`](../security/BACKUP-RECOVERY.md)).
2. **Padrão Expandir e Contrair (*Expand and Contract*):**
   - Para alterações estruturais sem indisponibilidade (*zero downtime*):
     - **Fase 1 (Expand):** Adicionar novo campo ou tabela mantendo o antigo ativo.
     - **Fase 2 (Migrate):** Atualizar código da aplicação para escrever em ambos e ler do novo.
     - **Fase 3 (Contract):** Remover o campo antigo somente no release seguinte.
3. **Prevenção de Bloqueio em Tabelas Volumosas:** Migrações que criam ou removem índices em tabelas com grande volume de registros devem utilizar mecanismos de DDL não-bloqueante suportados pelo SGBD alvo para evitar travamento de leitura e escrita em produção.
   - **Particularidade no PostgreSQL (`CREATE INDEX CONCURRENTLY`):** No PostgreSQL, o comando `CREATE INDEX CONCURRENTLY` evita o bloqueio de escritas, porém **não pode ser executado dentro de um bloco transacional (`BEGIN ... COMMIT`)**. Como diferentes ferramentas de migration possuem comportamentos distintos quanto ao envelopamento transacional automático, o runner de migrations precisa suportar e ser explicitamente configurado para executar essa operação fora de transação. Esta restrição é específica do PostgreSQL e não deve ser extrapolada como regra universal para outros SGBDs.
