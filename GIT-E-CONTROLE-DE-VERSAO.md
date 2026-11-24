# GOVERNANÇA DE GIT E CONTROLE DE VERSÃO

> **Status:** Norma Operacional de Versionamento  
> **Aplicação:** Todos os agentes de IA, manipulação de branches, commits, merges e deploys.

---

## 1. Topologia Linear de Branches

Para manter estabilidade máxima e prevenir que código imaturo atinja ambientes de homologação ou produção, o framework adota a seguinte esteira de branches:

```text
┌────────────────────────┐      ┌────────────────────────┐      ┌────────────────────────┐
│  feature/* ou hotfix/* │ ───► │     desenvolvimento    │ ───► │          main          │
│  (Trabalho individual) │      │  (Integração / Staging)│      │  (Produção blindada)   │
└────────────────────────┘      └────────────────────────┘      └────────────────────────┘
```

1. **Branches de Feature / Hotfix (`feature/<nome>` ou `desenvolvimento`):** Onde o agente e o desenvolvedor realizam a codificação diária, testes e validações.
2. **Branch de Homologação / Staging (quando aplicável):** Onde os recursos integrados são submetidos a testes de aceitação em contêineres e testes de ponta a ponta.
3. **Branch Principal de Produção (`main`):**
   - **A branch `main` é sagrada e inviolável.**
   - É terminantemente proibido qualquer commit direto na `main`.
   - A `main` recebe código exclusivamente via `merge --ff-only` vindo da branch de desenvolvimento/homologação já testada e validada.
   - Qualquer push para a `main` dispara o deploy em produção e **exige autorização expressa do proprietário**.

---

## 2. Padrão de Commits Semânticos (*Conventional Commits*)

Os agentes de IA devem produzir commits atômicos, claros e rastreáveis. Cada commit deve representar **uma única etapa funcional ou correção lógica**.

### 2.1. Formato Obrigatório
```text
<tipo>(<escopo>): <descrição curta no imperativo>

[corpo opcional explicando o porquê da alteração]

[referência a IDs do cronograma, ex: OP-12 ou ACH-03]
```

### 2.2. Tipos Permitidos
- `feat:` Uma nova funcionalidade ou tela para o usuário.
- `fix:` Correção de um bug ou comportamento incorreto.
- `docs:` Alterações exclusivamente em arquivos de documentação (`docs/`, `README.md`, etc.).
- `test:` Adição ou correção de suítes de testes sem alterar código de produção.
- `refactor:` Alteração no código que não corrige bug nem adiciona funcionalidade (melhoria estrutural).
- `chore:` Atualizações de build, configurações de ferramentas, linting ou dependências.

### 2.3. Bons e Maus Exemplos
- **BOM:** `feat(auth): adiciona validacao de senha forte com schema Zod [OP-04]`
- **BOM:** `fix(cartoes): corrige calculo de juros no pagamento parcial da fatura [OP-18]`
- **BOM:** `docs(api): atualiza schema do endpoint de conciliacao bancaria`
- **MAU:** `ajustes diversos e correções no código` *(vago, não semântico)*
- **MAU:** `wip` ou `update` *(sem escopo nem contexto)*

---

## 3. Checklist Obrigatório de Pré-Commit (*Closed Loop*)

Antes de rodar `git commit`, o agente de IA deve certificar-se de que:
1. `git status` foi executado para inspecionar exatamente quais arquivos estão sendo incluídos.
2. Nenhum arquivo acidental (`.env`, `*.sqlite`, `.DS_Store`, pastas temporárias) está staged.
3. O verificador de tipos (`typecheck`) passou com zero erros.
4. O linter (`lint`) passou sem advertências bloqueantes.
5. Os testes unitários relevantes foram executados e passaram.
6. A documentação em `docs/` foi atualizada caso o código tenha alterado contratos ou schemas.

---

## 4. Travas de Segurança e Proteção de Hooks

Para garantir que a governança seja respeitada inclusive por ferramentas automatizadas:
1. **Travas no Git (`.githooks/`):**
   - O repositório deve configurar hooks (`pre-commit`, `pre-push`) que bloqueiam push forçado (`--force`), commits diretos na `main` e commit de arquivos sensíveis.
2. **Proibição de Bypass:**
   - O agente **jamais deve utilizar a flag `--no-verify`** para burlar hooks de segurança.
   - Se um hook travar a execução, o agente deve diagnosticar a causa legítima da trava, corrigir o problema ou pedir orientação ao usuário.
3. **Travas em Agentes Específicos:**
   - No Claude Code, hooks de proteção (como `.claude/hooks/proteger-git.mjs`) monitoram comandos de terminal e recusam comandos git perigosos em nível de sistema.

---

## 5. Gerenciamento de Múltiplos Ambientes e `git worktree`

Em projetos que mantêm ambientes simultâneos (ex: branch `main` em uma pasta para produção e `desenvolvimento` em outra pasta):
- Utilize `git worktree` para manter cada branch em seu próprio diretório físico isolado.
- Nunca dê `git checkout` em uma branch que já esteja aberta em outra pasta de worktree.
- Nunca utilize `git stash` genérico sem rótulo, pois a pilha de stash é compartilhada entre todos os worktrees do mesmo repositório Git. Use `git stash push -m "nome-da-sessao"`.
