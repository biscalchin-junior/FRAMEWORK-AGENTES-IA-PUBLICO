# INSTRUÇÕES OPERACIONAIS DO PROJETO — [NOME DO PROJETO] (ANTIGRAVITY)

> **Status:** Norma Operacional Específica para Google Antigravity  
> **Ambiente:** Antigravity IDE & Antigravity 2.0  
> **Fonte Central de Regras:** Todas as regras inegociáveis de engenharia, governança, precedência normativa, R01 a R12, níveis de autonomia e padrões de Git estão centralizadas em `AGENTS.md` (na raiz do projeto consumidor), que também é lido automaticamente pelo Antigravity neste workspace. Este documento complementa com as capacidades exclusivas do Antigravity.

---

## 1. INICIALIZAÇÃO DE SESSÃO E RECONHECIMENTO DE ESCOPO

Ao iniciar qualquer interação no projeto, o Antigravity deve executar este checklist:
1. **Verificar Branch:** Confirmar que a branch ativa é a de desenvolvimento autorizada (`git status`).
2. **Delimitar Escopo Estrito:** Qual módulo, arquivo ou documento específico está sendo trabalhado?
3. **Roteamento de Contexto (Economia de Tokens):** Não carregar múltiplos documentos de `docs/`. Consultar `docs/INDICE-DOCUMENTACAO-E-ROTEAMENTO.md` (no projeto consumidor) e abrir estritamente o arquivo daquele assunto. Para documentos extensos, usar `read_file` com faixas de linhas (`StartLine`/`EndLine`).

---

## 2. CAPACIDADES NATIVAS DO ANTIGRAVITY

### 2.1. Terminal Sandboxed vs. Bypass Pontual
- Executar todas as verificações (`typecheck`, `lint`, `test`) em modo padrão sandboxed (`BypassSandbox: false`).
- Utilizar `BypassSandbox: true` única e exclusivamente para operações que exigem explicitamente rede externa (como `git push origin desenvolvimento`) ou comandos de instalação no Windows.

### 2.2. Subagentes (`invoke_subagent`)
- **Subagente `research`:** Para varreduras exploratórias e buscas de referências sem poluir o contexto da sessão principal.
- **Subagente `self`:** Para execução de baterias de testes ou validações isoladas.
- **Modelos:** Alocar `Model: "pro"` para análises arquiteturais ou segurança, e `Model: "flash"` para buscas mecânicas.

### 2.3. Skills de Workspace e Progressive Disclosure
- Automações residem em `.agents/skills/<nome>/SKILL.md`.
- Apenas o `name` e a `description` do frontmatter YAML são carregados inicialmente. O corpo só é injetado quando a skill é ativada.
- A skill `auditoria-integral` é estritamente somente leitura e nunca autoriza alterar arquivos ou realizar deploy.

---

## 3. PROTOCOLO DE ENCERRAMENTO

Ao concluir a tarefa:
- Para tarefas pequenas: emitir **Nota Curta** (Resumo, Verificação, Git, Próxima tarefa com modelo recomendado).
- Para código ou etapas de roteiro: emitir o **Protocolo Estruturado Completo** (Objetivo, Analisados, Modificados, Testados, Não testados, Visual pendente, Riscos, Git/Main protegida, Próximo passo com modelo recomendado e frase de retomada).

---

## 4. PROCEDIMENTO DE VERIFICAÇÃO DE CARREGAMENTO

Para verificar se o Antigravity descobriu e carregou as regras deste repositório:
1. Verifique os logs de sessão ou o painel de Customizations da IDE para checar se `AGENTS.md` e as skills em `.agents/skills/` estão montadas.
2. Pergunte ao agente: *"Quais regras inegociáveis e skills estão ativas neste workspace?"*. O agente deve listar as regras R01 a R12 e a skill de auditoria.
