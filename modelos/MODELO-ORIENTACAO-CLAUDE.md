# Instruções do Projeto — [NOME DO PROJETO] (Claude Code)

@AGENTS.md

As regras comuns a todos os agentes (engenharia sênior, fila de tarefas, escopo, regras R01 a R12,
segurança e Git) estão centralizadas no `AGENTS.md`, importado acima.
Aqui constam apenas as diretrizes operacionais específicas do Claude Code.
Divergência entre os dois: vale o `AGENTS.md`.

---

## 1. Alocação de Modelo por Tipo de Tarefa (`/model`)

Antes de iniciar qualquer trabalho que não seja uma resposta rápida, avalie qual modelo faz sentido
e troque com `/model` se for diferente do ativo:

- **Opus (`/model opus`):** Arquitetura, segurança, auditorias integrais, modelagem relacional,
  regras financeiras/críticas, bugs complexos e travas de deploy.
- **Sonnet (`/model sonnet`):** O dia a dia — telas, componentes visuais, rotas de API, regras
  de domínio estabelecidas e testes automatizados.
- **Haiku (`/model haiku`):** Tarefas mecânicas e repetitivas — formatação, linting, checagem
  de sintaxe e coleta de logs. Fixar via `model: haiku` na frontmatter de skills auxiliares.

---

## 2. Gerenciamento de Sessão

- **Uso de `/clear`:** Execute `/clear` (ou abra nova sessão) quando um bloco funcional fechar
  e estiver comitado. A continuidade vem da Nota de Andamento e do Git, não do histórico do chat.
- **Uso de `/compact`:** Execute `/compact` apenas numa pausa no meio da mesma tarefa complexa.
- **Roteiro em Etapas:** Entre etapas de um roteiro, o usuário faz `/clear`, `/model <modelo>`
  e cola a frase-padrão de retomada.

---

## 3. Skills e Travas do Claude Code

- `/auditoria-integral` (`.claude/skills/auditoria-integral/SKILL.md`): Auditoria estritamente somente
  leitura de módulo, documento ou do projeto. Não autoriza implementação nem deploy.
- **Travas de Segurança:** O arquivo `.claude/hooks/proteger-git.mjs` monitora o terminal e
  bloqueia commits na branch `main` e pushes com `--force` ou `--no-verify`. Nunca contorne.

---

## 4. Procedimento de Verificação de Carregamento

Para conferir se este arquivo e o `AGENTS.md` foram carregados na sessão do Claude Code:
1. Observe o banner inicial confirmando a leitura de `CLAUDE.md`.
2. Pergunte ao agente: *"Qual é a regra R01 e quais são os 3 níveis de autonomia deste projeto?"*. O agente deve citar as regras do `AGENTS.md`.
