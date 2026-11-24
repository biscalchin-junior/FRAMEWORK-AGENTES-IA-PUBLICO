# Diretrizes de Revisão de Código (Code Review)

**Versão:** 2.0.0  
**Área:** Engenharia e Qualidade (`engineering/`)  
**Status:** Vigente  
**Classificação de Risco:** R2/R3  

---

## 1. O Papel do Code Review na Governança

A revisão de código por pares (*Code Review*) constitui a principal barreira técnica de contenção contra defeitos, regressões de performance e vulnerabilidades de segurança antes da integração na base de código principal.

Agentes de IA atuando como revisores devem adotar uma **postura adversarial construtiva**: assumir que o código sob revisão pode conter falhas ocultas de concorrência, casos de borda não tratados ou violações de governança, examinando cada linha com rigor sênior e emitindo pareceres objetivos e fundamentados.

---

## 2. Anatomia de um Pull Request de Alta Qualidade

Todo Pull Request (PR) submetido por engenheiros ou agentes deve conter obrigatoriamente:

```markdown
## 1. Motivação e Contexto
Breve explicação do problema de negócio ou bug resolvido, referenciando a issue relacionada (ex.: Closes #142).

## 2. Solução Implementada
Resumo das decisões técnicas adotadas, módulos alterados e eventuais decisões arquiteturais relevantes.

## 3. Classificação de Risco Operacional
- [ ] R0 / R1 (Apenas documentação ou diagnóstico)
- [ ] R2 (Lógica comum de negócio com testes unitários)
- [x] R3 (Autenticação, alterações de schema de banco, APIs)
- [ ] R4 (Produção, pagamentos, infraestrutura, migrações destrutivas)

## 4. Evidências de Validação
- Resultados dos testes automatizados executados localmente.
- Comprovação de cobertura de testes nos novos métodos.
- Saída de execução dos linters e secret scanning (Gitleaks limpo).

## 5. Plano de Reversão (Rollback)
Como desfazer a alteração caso ocorra incidente em produção (ex.: script de down migration, feature flag de desligamento).
```

---

## 3. Checklist Obrigatório para o Revisor

Ao inspecionar o diff de um PR, o revisor (seja humano ou agente auditor) deve verificar rigorosamente:

### 3.1 Correção e Lógica
- [ ] O código resolve o problema proposto sem introduzir comportamentos colaterais não solicitados?
- [ ] Casos de borda (valores nulos, arrays vazios, strings gigantes, timeouts de rede) foram explicitamente tratados?
- [ ] Há tratamento de concorrência e condições de corrida (*race conditions*) em operações compartilhadas?

### 3.2 Segurança e Privacidade
- [ ] Não há chaves de API, senhas, tokens ou dados pessoais sensíveis expostos no diff.
- [ ] Todas as queries de banco de dados utilizam parâmetros vinculados (*Prepared Statements*).
- [ ] As rotas de API possuem checagem formal de autorização e verificação de propriedade de objeto (BOLA/OWASP API1).

### 3.3 Arquitetura e Padrões
- [ ] A alteração respeita os limites de módulos estabelecidos em [`engineering/ARQUITETURA-SISTEMAS.md`](./ARQUITETURA-SISTEMAS.md)?
- [ ] Novas dependências foram devidamente justificadas e auditadas contra CVEs?
- [ ] Não há violação do princípio YAGNI ou introdução de abstrações prematuras?

### 3.4 Testes e Observabilidade
- [ ] Novos fluxos de negócio possuem testes automatizados correspondentes?
- [ ] Há emissão de logs estruturados nos pontos de erro e eventos de segurança?
- [ ] Métricas e spans de rastreabilidade foram configurados para operações de longa duração?

---

## 4. Anti-Patterns no Processo de Code Review

1. **Aprovação Superficial (*Rubber Stamping*):** Aprovar PRs grandes em poucos segundos sem ler o código ou sem verificar os testes.
2. **Debate Sobre Estilo Visual (*Bikeshedding*):** Discutir indentação, quebras de linha ou vírgulas finais em comentários de PR. Tais regras devem ser 100% delegadas a linters e formatadores automatizados (Prettier, Black, ESLint).
3. **Pull Requests Excessivamente Extensos (Heurística de Atenção > 400 linhas):**
   - Alterações volumosas concentradas em um único PR reduzem a eficácia da inspeção humana e aumentam o risco de defeitos passarem despercebidos.
   - O referencial de **400 linhas** deve ser tratado como **heurística de atenção** (e não como limite absoluto de bloqueio cego), **excluindo-se da contagem interpretativa *lockfiles*, *migrations* geradas automaticamente, *fixtures*/massas de teste e documentação**.
   - O dimensionamento adequado de um PR deve avaliar conjuntamente **complexidade lógica, classificação de risco operacional (R0 a R4), quantidade de arquivos de produção modificados e capacidade real de revisão**, fatiando entregas complexas em PRs atômicos e incrementais sempre que possível.
