# CATÁLOGO E GUIA DE IMPLEMENTAÇÃO DE SKILLS E WORKFLOWS

> **Status:** Catálogo Técnico de Referência  
> **Compatibilidade:** Google Antigravity IDE e Claude Code CLI

---

## 1. O que são Skills no Desenvolvimento Assistido por IA

Skills são pacotes modulares de procedimentos, checklists e ferramentas que ensinam os agentes de IA a executar rotinas repetíveis ou complexas com alta consistência.

> [!NOTE]
> **Evolução de Workflows para Skills:**  
> No Antigravity, os fluxos antigos (`.agents/workflows/*.md`) foram depreciados e substituídos pelo formato de **Skills** (`.agents/skills/<nome>/SKILL.md`), que contam com suporte a slash commands no chat, acionamento semântico automático e suporte a arquivos auxiliares (scripts, templates e referências).

---

## 2. Estrutura Padrão de uma Skill

Toda skill de workspace deve residir em seu próprio diretório:

```text
.agents/skills/<nome-da-skill>/        # No Antigravity
ou
.claude/skills/<nome-da-skill>/         # No Claude Code
│
├── SKILL.md                            # Obrigatório: Ponto de entrada com YAML frontmatter
├── scripts/                            # Opcional: Scripts de automação (.sh, .mjs, .ps1)
├── examples/                           # Opcional: Exemplos de payloads ou retornos esperados
├── resources/                          # Opcional: Templates e arquivos base
└── references/                         # Opcional: Manuais densos para leitura sob demanda
```

---

## 3. O Cabeçalho Obrigatório (`YAML Frontmatter`)

O arquivo `SKILL.md` deve obrigatoriamente iniciar com o bloco YAML:

```markdown
---
name: auditoria-integral
description: >-
  Auditoria independente e estritamente somente leitura de um módulo, schema ou do repositório.
  Cruza documentação com código, classifica achados por severidade e entrega relatório
  estruturado sem alterar nenhum arquivo.
argument-hint: <modulo-ou-assunto>
---

# Auditoria Integral

[Corpo detalhado de instruções para o agente...]
```

### Campos do Frontmatter:
- **`name`** (string, obrigatório): Identificador único da skill, em minúsculas e separado por hífens. Torna-se o slash command no chat (ex: `/auditoria-integral`).
- **`description`** (string, obrigatório): **O campo mais importante para a economia de tokens.** O agente lê esta descrição no início da sessão para decidir se precisa ativar a skill. Deve descrever claramente **o que** a skill faz e **quando** deve ser usada.
- **`argument-hint`** (string, opcional): Dica exibida no chat para guiar o usuário sobre quais parâmetros passar (ex: `<modulo-ou-assunto>`).

---

## 4. Catálogo de Skills Essenciais Recomendadas para Projetos

### 4.1. Skill: `auditoria-integral`
- **Finalidade:** Executar inspeção profunda de ponta a ponta sem alterar arquivos.
- **Modo:** Estritamente Somente Leitura.
- **Saída:** Relatório executivo com quadro de achados (Crítico, Alto, Médio, Baixo, Informativo) e plano de ação.

### 4.2. Skill: `loop-fechado`
- **Finalidade:** Executar a bateria de verificação integrada (`typecheck` $\rightarrow$ `lint` $\rightarrow$ `test` $\rightarrow$ `build`) em uma única chamada.
- **Saída:** Resumo com evidências de execução e confirmação de prontidão para commit.

### 4.3. Skill: `proteger-git` (Hook de Terminal)
- **Finalidade:** Interceptar chamadas de terminal impedindo comandos perigosos na branch `main`, flags `--force` e manipulação indevida de segredos.
- **Modo:** Travamento preventivo (*Fail-Closed*).

### 4.4. Skill: `nova-decisao`
- **Finalidade:** Gerar uma nova ADR (Architecture Decision Record) estruturada a partir de uma proposta de arquitetura debatida na sessão.
- **Saída:** Arquivo em `docs/adrs/` preenchido com status `PROPOSTA`.
