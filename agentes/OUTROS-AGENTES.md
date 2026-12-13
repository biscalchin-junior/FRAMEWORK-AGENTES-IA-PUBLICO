# GUIA DE GOVERNANÇA PARA DEMAIS AGENTES E FERRAMENTAS DE IA

> **Status:** Diretriz de Compatibilidade Universal (Nível 4)
> **Destinatários:** Cursor, Windsurf (hoje Devin Local, ver abaixo), Cline, GitHub Copilot e ferramentas futuras. Roo-Code não foi conferido (**não confirmado**).
> **Ferramentas com manual próprio:** [Claude Code](./CLAUDE.md), [Antigravity](./ANTIGRAVITY.md), [Codex](./CODEX.md), [Gemini CLI](./GEMINI.md).

---

## FICHA TÉCNICA

| Item | Especificação |
|---|---|
| **Conferido em** | 05/12/2026, **conforme a documentação oficial. Não testado na máquina.** Nenhuma destas ferramentas foi aberta; só foi lida a documentação. |
| **Fontes oficiais** | [Cursor: regras](https://cursor.com/docs/context/rules) · [Windsurf: documentação](https://docs.windsurf.com) · [Cline: regras](https://docs.cline.bot/customization/cline-rules) · [Copilot: instruções do repositório](https://docs.github.com/en/copilot/how-tos/configure-custom-instructions/add-repository-instructions) · [Copilot: visão geral das instruções](https://docs.github.com/en/copilot/concepts/prompting/response-customization) |

**Atenção: dois endereços oficiais mudaram de dono ou de nome.** Em 05/12/2026:
- `cursor.com/docs` redireciona (permanentemente) para a documentação do **Grok Build** (`docs.grok.com/build`). A página de regras traz o mesmo formato do Cursor (`.cursor/rules/*.mdc`) e lê `AGENTS.md`. Se o seu Cursor é o produto antigo ou uma versão renomeada, **não foi possível confirmar**: confira o que a sua instalação mostra.
- `docs.windsurf.com` redireciona (permanentemente) para a documentação do **Devin Local** (`docs.devin.ai/desktop`), que importa os arquivos antigos do Windsurf (`.windsurfrules`, `.windsurf/rules/`).

A documentação muda com frequência. Em dúvida sobre um recurso, confira a página oficial antes de agir.

---

## 1. Princípio da Fonte Única da Verdade

> **A regra de ouro:** o `AGENTS.md` na raiz do projeto é a fonte canônica para **qualquer** agente.

**O que mudou:** as quatro ferramentas abaixo já leem `AGENTS.md` por conta própria (cada uma com suas ressalvas). Na maioria dos casos, **não é preciso criar um arquivo redirecionador**; o `AGENTS.md` basta. Só crie arquivo próprio da ferramenta onde a tabela diz que ele é necessário, e mantenha-o como mero ponteiro para o `AGENTS.md`, nunca como cópia das regras. Se houver divergência, vale o `AGENTS.md` (Nível 3 sobre Nível 4).

Arquivos de regras são **contexto, não trava**: o agente pode errar. O que não pode acontecer em hipótese alguma precisa de recurso de bloqueio da própria ferramenta (permissões, ganchos), conforme a seção 4.

---

## 2. Matriz de configuração por ferramenta (segundo a documentação)

| Ferramenta | Lê o `AGENTS.md`? | Outros arquivos de instrução | Observações |
|---|---|---|---|
| **Cursor** | Sim, como alternativa simples às regras. `AGENTS.md` aninhados se combinam com os das pastas acima; o mais específico prevalece. | `.cursor/rules/*.mdc` (projeto), regras de usuário e regras de equipe (planos Team/Enterprise). | O arquivo `.mdc` precisa de cabeçalho (`description`, `globs`, `alwaysApply`); `.md` simples em `.cursor/rules` é **ignorado** no app de janelas, mas lido no terminal. O `.cursorrules` antigo **não aparece** na página atual (**não confirmado**). |
| **Windsurf (Devin Local)** | Sim: `AGENTS.md`, `AGENTS.local.md` (pessoal, fora do Git) e `AGENT.md`, sempre ativos, na raiz e em cada pasta até a pasta de trabalho. | `.devin/rules/*.md` com `trigger` (`always_on`, `glob`, `model_decision`, `manual`); `~/.devin/rules/`; arquivos antigos `.windsurf/rules/*.md` e `.windsurfrules` são importados. | Tem ganchos (*hooks*), skills, plugins e subagentes. |
| **Cline** | Sim: `AGENTS.md` e `~/.agents/AGENTS.md`. | `.clinerules/` ou `.cline/rules/` (projeto), regras globais em pasta do sistema; detecta `.cursorrules` e `.windsurfrules`. | Cada regra tem um interruptor no painel Rules; no conflito, regra do projeto vence a global. |
| **GitHub Copilot** | **Depende do recurso.** A documentação lista `AGENTS.md` (ou `CLAUDE.md`/`GEMINI.md` na raiz) como "instruções de agente", "ainda não suportadas por todos os recursos do Copilot". | `.github/copilot-instructions.md` (todo o repositório); `.github/instructions/**/*.instructions.md` (por caminho); instruções pessoais e da organização. | Precedência no Copilot Chat do GitHub.com: pessoal > por caminho > do repositório > agente (`AGENTS.md`) > organização. Na revisão de pull request, ele lê as instruções do **ramo com as mudanças**. Confira a matriz de suporte oficial do seu cliente e IDE. |

**Consequência prática para o Copilot:** como o suporte ao `AGENTS.md` varia, crie `.github/copilot-instructions.md` curto apontando para o `AGENTS.md` (modelo na seção 5.4). Instruções do Copilot vão em **toda** mensagem: mantenha-as curtas.

---

## 3. Procedimento de verificação de carregamento universal

Para qualquer ferramenta (Cursor, Windsurf, Cline, Copilot):

1. **Sonda de conformidade.** Envie no chat:
   > *"Qual é a hierarquia de 8 níveis definida no AGENTS.md e qual é a proibição expressa para a branch main?"*
2. **Critério de aceite.** O agente deve dizer que o Nível 0 são as instruções do sistema e os guardrails da ferramenta e que é proibido commit ou push direto na `main`. Se não souber responder, a ferramenta não carregou o `AGENTS.md`: revise a configuração local.
3. **Painéis de cada ferramenta:** o Cline lista as regras detectadas no painel Rules (com interruptor); o Devin Local lista o que carregou na tela Customize; no Cursor, use a tela de regras/Customize. Nenhum desses painéis foi aberto nesta conferência.

---

## 4. Modelo, consumo e travas (comum às quatro)

- **Modelo:** cada ferramenta tem seletor próprio (não detalhado aqui). A regra do framework vale em todas: o **usuário escolhe** o modelo por etapa; o agente **não troca sozinho**, só recomenda (mais forte para `R3`/`R4`, intermediário no dia a dia, leve em tarefa mecânica). Ver [orientação de modelos](../modelos/MODELO-ORIENTACAO-ANTIGRAVITY.md).
- **Sem subagentes para economizar.** Windsurf/Devin Local e outras oferecem subagentes; cada um gasta contexto e chamadas próprios. Só use se o usuário pedir de forma expressa, avisando que o gasto sobe.
- **Consumo e contexto:** `AGENTS.md` curto; conversa nova ao fechar bloco funcional commitado; instruções longas e raras em arquivos lidos sob demanda, não sempre ligados.
- **Segredos e travas:** o framework **não instala** trava de segredos para estas ferramentas, e **nenhuma foi testada**. A proteção de `.env`, chaves e dumps é **só por instrução** (regra de segredos do `AGENTS.md`). O Devin Local documenta ganchos que executam comandos em eventos do agente; Cursor, Cline e Copilot têm configurações de permissão próprias que não foram conferidas aqui. Se o projeto usa uma delas com dado sensível, proponha ao usuário o recurso de bloqueio da ferramenta e peça autorização antes de criar. O agente **nunca** desativa, edita ou contorna trava por conta própria (Cláusula Pétrea 1 e Salvaguardas do `AGENTS.md`).
- **Comandos do framework** (`/triagem`, `/escopo` etc.): o instalador não cobre estas ferramentas. **Não assuma** que existam; sem eles, siga o fluxo escrito no `AGENTS.md`: escopo aprovado por escrito antes de implementar.

---

## 5. Modelos de arquivo por ferramenta

Use só onde a seção 2 indicar que faz falta. Todos apontam para o `AGENTS.md`.

### 5.1. Cursor
O `AGENTS.md` na raiz basta. Se preferir regra de projeto, crie `.cursor/rules/framework.mdc` (extensão `.mdc` obrigatória):
```markdown
---
description: Regras do framework (fonte única: AGENTS.md)
alwaysApply: true
---
Leia e siga as diretrizes e regras operacionais (R01 a R12) definidas em `AGENTS.md`.
Em caso de conflito, o `AGENTS.md` prevalece.
Consulte `docs/INDICE-DOCUMENTACAO-E-ROTEAMENTO.md` para carregar só o documento necessário.
```

### 5.2. Windsurf (Devin Local)
O `AGENTS.md` na raiz basta (é lido como regra sempre ativa). Para regras que variam por arquivo, use `.devin/rules/*.md` com `trigger: glob` ou `model_decision`. Um `.windsurfrules` antigo continua sendo importado.

### 5.3. Cline
O `AGENTS.md` na raiz basta. Para regra própria do Cline, crie `.clinerules/framework.md`:
```markdown
# Regras do Projeto — Cline

As restrições de segurança, a proteção de branches (proibido commit direto na main),
a proteção de segredos e os 3 níveis de autonomia estão em `AGENTS.md`. Siga-o.
```

### 5.4. GitHub Copilot (`.github/copilot-instructions.md`)
```markdown
# Instruções para o GitHub Copilot

Respeite a hierarquia normativa e as regras documentadas em `AGENTS.md`.
Não invente parâmetros nem regras de negócio que a documentação do projeto não especifica.
```
Mantenha curto: segundo a documentação, as instruções acompanham toda mensagem. Não coloque segredos nem dados pessoais.

---

## 6. Diretrizes comuns para qualquer ferramenta nova

Qualquer agente que interagir com o repositório deve:
1. Ler o `AGENTS.md` antes de gerar código.
2. Não tocar em arquivos de produção (`main`) nem em bancos de dados reais.
3. Não criar arquivos `.env` com senhas em texto claro.
4. Respeitar a política de economia de tokens e leitura progressiva.
5. Deixar a **Nota de Andamento** ao concluir seu turno.
