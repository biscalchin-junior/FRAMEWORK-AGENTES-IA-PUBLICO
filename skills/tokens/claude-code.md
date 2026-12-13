# /tokens no Claude Code

Parte lida só no Claude Code. Vale junto com o `SKILL.md`.

## Como fazer cada coisa

| Ação | Como |
|---|---|
| Chamar | `/tokens`, `/tokens cortar` ou `/tokens peso` |
| Trocar de modelo | `/model` ou o seletor de modelo do editor ou do programa. Mais capaz: Opus; intermediário: Sonnet |
| Conversa nova | `/clear` no terminal; no editor ou no programa, o botão de conversa nova |
| Ver o consumo | `/context` (por tipo) e `/cost` (a conferir no editor e no programa) |

**Nome do modelo:** sempre que citar um nível, inclusive na última linha, escreva o nome junto: `mais capaz (Opus)`, `intermediário (Sonnet)`, `leve (Haiku)`. Aqui não há comando para listar modelos: esses nomes acompanham a versão atual. Se o seu contexto listar os modelos disponíveis agora, decida por ele e diga o escolhido.

## Limites próprios

- **Procure e leia só com as ferramentas de busca e de leitura**, nunca pelo terminal: há projetos com trava que barra qualquer comando que cite a configuração do Claude. O terminal serve só para a medição, para `git worktree list` e para contar caracteres de arquivos **fora** de `.claude/` e `.git/`.
- **Não abra** `.mcp.json`, `~/.claude.json` nem a configuração geral do usuário. Antes de ler `.claude/settings.json` ou `.claude/settings.local.json`, busque neles, no modo que **só lista o arquivo**: `"env"\s*:|apiKeyHelper|(?i)(bearer |api[_-]?key|password\s*=|secret\s*=|token\s*=)`. Achou: não abra; diga ao usuário que não conferiu.

## Medição

**Antes:** com a **ferramenta de busca**, no modo que **só lista o arquivo**, procure `"(SessionStart|Setup)"\s*:` em `.claude/settings.json` e `.claude/settings.local.json` (não precisa abrir nenhum dos dois). Não achou: meça. Achou: a medição abre uma sessão sem tela que **executa esses ganchos**; diga em qual arquivo estão e pergunte antes de medir (acrescente `, pode medir` ao texto pronto). Se a ferramenta for abrir janela de autorização, escreva antes, em português: **AÇÃO, MOTIVO, RISCO, CONSEQUÊNCIA, RECOMENDAÇÃO**.

Rode na pasta do projeto:

- PowerShell, Mac ou Linux: `claude -p "/context" --no-session-persistence --output-format json`
- Git Bash: `MSYS_NO_PATHCONV=1 claude -p "/context" --no-session-persistence --output-format json` (**sem a variável, o Git Bash troca `/context` por um caminho de pasta, e isso vai como mensagem cobrada**).

Confira na resposta `"local_command":"context"` e `"total_cost_usd":0`. Se não vier assim, **não repita**: avise que a chamada pode ter sido cobrada. O campo `result` traz as categorias, os arquivos de memória e instrução, e as habilidades. Se o comando `claude` não existir, siga sem ele e marque **todos** os números como estimativa grosseira.

**Proporção para estimar o resto:** some os caracteres dos arquivos de instrução **do projeto** que a medição listou (fora de `.claude/`) e divida pela soma dos tokens que ela deu a eles; sem nenhum, use a faixa do `SKILL.md`. De arquivo dentro de `.claude/`, informe só as linhas (busca `^`, modo contagem).

Diga ao usuário que a medição pelo terminal pode dar menos que a conversa no editor, que carrega coisas a mais.

## Tipo 1: o que carrega no começo

Além do que está no `SKILL.md`:

- **Arquivos puxados com `@`** dentro das instruções: cada um entra junto.
- **`.claude/rules/*.md` sem `paths:`** no cabeçalho: entra sempre. Sugestão: acrescentar `paths:`.
- **Índice de memória** (`MEMORY.md`): linhas, tamanho, linhas longas, linhas sobre trabalho já encerrado e o que repete as instruções. Só as primeiras **200 linhas ou 25 KB** entram: acima disso há nota que nem é vista.
- **Publicação de páginas:** entra com os conectores, no `/conectores`.

## Tipo 2

Procure também em `.claude/rules` e em `.claude/skills` e `.claude/commands` do projeto.

## Tipo 3: o que entra sozinho no meio

- **`CLAUDE.md`, `CLAUDE.local.md` e `AGENTS.md` em subpastas** (fora dependências e saídas de build): entram quando o agente lê um arquivo ali. O `AGENTS.md` de subpasta entra se a pasta não tiver `CLAUDE.md` próprio, ou se o `CLAUDE.md` de lá o puxar com `@`. Aponte os que não são instrução deste projeto (modelo, exemplo, cópia, código de terceiros, manual com esse nome). Sugestão, só para esses: `claudeMdExcludes` em `.claude/settings.local.json`, ou renomear se nada depender do nome; conferir em conversa nova.
- **Pastas `.claude/skills` em subpastas:** as habilidades podem passar a aparecer quando o agente trabalha ali.
- **Ganchos que acrescentam texto:** `SessionStart` (uma vez), `UserPromptSubmit` (**a cada pedido**) e os que devolvem `additionalContext` (ex.: `PostToolUse`).

## Sinal de uso

Use os registros do projeto (`~/.claude/projects/<nome>/*.jsonl`; `<nome>` é o caminho do projeto com tudo que não é letra sem acento ou número trocado por `-`), com a ferramenta de busca, **só contando**: cada busca devolve uma lista longa. Some os registros das outras pastas de trabalho do mesmo projeto (`git worktree list`) e diga quais entraram. Não gaste busca para tirar a conversa atual: avise que ela pode estar contada.

- arquivo lido: `"name":"Read","input":\{"file_path":"[^"]*NOMEDOARQUIVO"`
- arquivo lido **inteiro**: o mesmo, terminando em `NOMEDOARQUIVO"\}`
- habilidade chamada pelo assistente: `"name":"Skill","input":\{"skill":"(anthropic-skills:)?NOME"`
- comando ou habilidade **digitado** pelo usuário: `"content":"(<command-message>[^<]*</command-message>\\n)?<command-name>/(anthropic-skills:)?NOME[<:]`

Prova antes de concluir "sem uso": `"name":"Read","input":\{"file_path":"` tem de achar algo. Se não achar, não conclua.
