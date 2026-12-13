# INSTRUÇÕES OPERACIONAIS DO PROJETO — [NOME DO PROJETO] (ANTIGRAVITY)

> **Status:** Norma Operacional Específica para Google Antigravity  
> **Ambiente:** Antigravity (App, CLI e IDE)  
> **Fonte Central de Regras:** Todas as regras inegociáveis de engenharia, governança, precedência normativa, R01 a R12, níveis de autonomia e padrões de Git estão centralizadas em `AGENTS.md` (na raiz do projeto consumidor), que também é lido automaticamente pelo Antigravity neste workspace. Este documento complementa com as capacidades exclusivas do Antigravity. Detalhes e fontes oficiais: `agentes/ANTIGRAVITY.md` do framework.

---

## 1. INICIALIZAÇÃO DE SESSÃO E RECONHECIMENTO DE ESCOPO

Ao iniciar qualquer interação no projeto, o Antigravity deve executar este checklist:
1. **Verificar Branch:** Confirmar que a branch ativa é a de desenvolvimento autorizada (`git status`).
2. **Delimitar Escopo Estrito:** Qual módulo, arquivo ou documento específico está sendo trabalhado?
3. **Roteamento de Contexto (Economia de Tokens):** Não carregar múltiplos documentos de `docs/`. Consultar `docs/INDICE-DOCUMENTACAO-E-ROTEAMENTO.md` (no projeto consumidor) e abrir estritamente o arquivo daquele assunto. Para documentos extensos, usar `read_file` com faixas de linhas (`StartLine`/`EndLine`).

---

## 2. CAPACIDADES NATIVAS DO ANTIGRAVITY

### 2.1. Terminal em Sandbox vs. Saída Pontual
- Executar todas as verificações (`typecheck`, `lint`, `test`) dentro da sandbox (`BypassSandbox: false`).
- Usar `BypassSandbox: true` única e exclusivamente para operações que exigem rede externa (como `git push`) ou instalação de pacotes, e só com aprovação do usuário.
- Manter o preset de permissão em `Default`. `Auto` e `Turbo` só com autorização expressa do Proprietário.

### 2.2. Modelo e Subagentes
- **O modelo é escolhido pelo usuário.** O agente **não troca de modelo sozinho**: ao fim de cada etapa, recomenda o modelo e o nível de raciocínio da próxima (mais forte para `R3`/`R4`, intermediário no dia a dia, leve em tarefa mecânica) e espera o usuário trocar.
- **Não usar subagentes (`invoke_subagent`) para economizar tokens.** Cada um abre conversa própria e gasta mais. Só usar se o usuário pedir de forma expressa, avisando que o gasto sobe.

### 2.3. Skills de Workspace e Progressive Disclosure
- Automações residem em `.agents/skills/<nome>/SKILL.md`, direto dentro de `skills/` (subpastas aninhadas são ignoradas).
- Apenas o `name` e a `description` do frontmatter YAML são carregados inicialmente. O corpo só é lido quando a skill é ativada.
- A skill `auditoria-integral` (quando instalada) é estritamente somente leitura e nunca autoriza alterar arquivos ou realizar deploy.

---

## 3. PROTOCOLO DE ENCERRAMENTO

Ao concluir a tarefa:
- Para tarefas pequenas: emitir **Nota Curta** (Resumo, Verificação, Git, Próxima tarefa com modelo recomendado).
- Para código ou etapas de roteiro: emitir o **Protocolo Estruturado Completo** (Objetivo, Analisados, Modificados, Testados, Não testados, Visual pendente, Riscos, Git/Main protegida, Próximo passo com modelo recomendado e frase de retomada).

---

## 4. PROCEDIMENTO DE VERIFICAÇÃO DE CARREGAMENTO

Para verificar se o Antigravity descobriu e carregou as regras deste repositório:
1. No App/IDE, abra Customizations no painel do agente; na CLI, use `/hooks` e `/context`. Confira se `AGENTS.md` e as skills em `.agents/skills/` aparecem.
2. Pergunte ao agente: *"Quais regras inegociáveis e skills estão ativas neste workspace?"*. O agente deve listar as regras R01 a R12 e as skills instaladas.
