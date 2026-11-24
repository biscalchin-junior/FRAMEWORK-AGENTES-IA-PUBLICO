# Checklist Unificado de Verificação de Segurança

**Versão:** 2.0.0  
**Área:** Segurança e Defesa em Profundidade (`security/`)  
**Status:** Vigente  
**Classificação de Risco:** R0 a R4  

---

## 1. Finalidade do Checklist

Este checklist consolida as verificações obrigatórias de segurança que devem ser executadas antes de:
1. Submeter um Pull Request (PR) ou solicitar revisão de código.
2. Promover alterações entre ambientes (Desenvolvimento $\rightarrow$ Staging $\rightarrow$ Produção).
3. Conceder permissões operacionais elevadas a agentes de IA.

---

## 2. Verificações por Portão de Risco Operacional

### Portão R0 / R1 — Diagnósticos e Documentação
- [ ] **Sem Segredos em Textos:** Nenhum exemplo de documentação contém chaves de API, senhas, tokens reais ou dados sensíveis.
- [ ] **Sem PII Real:** Documentação e amostras de dados utilizam exclusivamente dados sintéticos e fictícios.
- [ ] **Links Seguros:** Links externos referenciam HTTPS e fontes confiáveis; nenhum link suspeito foi injetado.

### Portão R2 — Lógica de Aplicação e Código Comum
- [ ] **Validação de Entrada:** Todas as entradas de usuários ou APIs passam por schemas de validação estritos (*allowlists*).
- [ ] **Sem Concatenação de Comandos:** Comandos de terminal ou processos filhos não usam interpolação dinâmica de strings.
- [ ] **Sem Dependências Não Verificadas:** Nenhuma nova dependência externa foi adicionada sem prévia conferência de reputação, mantenedores e ausência de CVEs.
- [ ] **Lockfile Atualizado:** Arquivos de trava (`package-lock.json`, `poetry.lock`, etc.) estão sincronizados e comitados.
- [ ] **Testes Automatizados:** Testes unitários cobrem cenários felizes e cenários de erro/rejeição de entradas inválidas.

### Portão R3 — Autenticação, Dados e APIs
- [ ] **OWASP Top 10 Revisado:** O código foi analisado contra as principais vulnerabilidades (XSS, CSRF, SSRF, Broken Access Control).
- [ ] **Queries 100% Parametrizadas:** Nenhuma consulta SQL utiliza concatenação de strings; todos os parâmetros utilizam *Prepared Statements* ou ORM seguro.
- [ ] **Checagem de Autorização de Objeto (BOLA):** O backend valida formalmente se o usuário autenticado é o dono do recurso manipulado.
- [ ] **CORS e Headers HTTP:** Origens de CORS são estritas; headers de proteção (`HSTS`, `CSP`, `X-Content-Type-Options`) estão ativos.
- [ ] **Logs Seguros e Sanitizados:** Nenhum dado sensível (senhas, cartões, dados médicos, tokens) é emitido nos logs da aplicação.
- [ ] **Rate Limiting Ativo:** Endpoints sensíveis (login, recuperação de senha, checkout, envio de mensagens) possuem limitação de taxa de requisições.

### Portão R4 — Produção, Infraestrutura e Migrações
- [ ] **Aprovação Humana Registrada:** O Proprietário ou Tech Lead aprovou formalmente a alteração por escrito.
- [ ] **Sem Comandos Destrutivos Autônomos:** Não há comandos `DROP`, `TRUNCATE` ou exclusão irreversível de recursos sem plano de rollback testado.
- [ ] **Backup Verificado:** Existe snapshot recente e válido do banco de dados antes da execução de migrações estruturais.
- [ ] **Contêineres com Usuário Não-Root:** Dockerfile e manifestos Kubernetes rodam sob usuário não privilegiado com `readOnlyRootFilesystem: true`.
- [ ] **Sem Portas Administrativas Abertas:** SSH (22) e RDP (3389) não estão abertos para a internet na infraestrutura provisionada.
- [ ] **Auditoria de Segredos Limpa:** Varredura com Gitleaks ou ferramenta equivalente executada sem nenhuma ocorrência de chave exposta no diff.

---

## 3. Protocolo de Bloqueio Imediato

Se **qualquer** um dos itens abaixo for detectado, o PR ou deploy deve ser **bloqueado sumariamente**:
1. Ocorrência de credencial, chave de API ou certificado privado no diff do Git.
2. Injeção de dependência com CVE de severidade Alta ou Crítica sem correção.
3. Query SQL contendo interpolação de strings.
4. Remoção ou bypass de verificações de autenticação/autorização em rotas protegidas.
5. Tentativa de push direto para branch protegida sem revisão.
