# MANUAL OPERACIONAL PARA CLAUDE CODE

> **Status:** Adaptador Técnico Especializado (Nível 4)
> **Importação Central:** governança, regras R01–R12, níveis de precedência, níveis de autonomia e padrões de Git ficam no `AGENTS.md`. Este manual só trata do que é exclusivo do Claude Code.

---

## FICHA TÉCNICA

| Item | Especificação |
|---|---|
| **Ferramenta** | Claude Code (CLI e extensão do VS Code). Os números de versão citados abaixo são os exigidos por cada recurso, segundo a documentação. |
| **Conferido em** | 05/12/2026, **conforme a documentação oficial. Não testado na máquina.** |
| **Fonte oficial** | [Memória e `CLAUDE.md`](https://code.claude.com/docs/en/memory.md) · [Modelos e esforço](https://code.claude.com/docs/en/model-config.md) · [Hooks](https://code.claude.com/docs/en/hooks.md) · [Skills](https://code.claude.com/docs/en/skills.md) · [Subagentes](https://code.claude.com/docs/en/sub-agents.md) · [Permissões](https://code.claude.com/docs/en/permissions.md) · [Configurações](https://code.claude.com/docs/en/settings.md) · [Custos](https://code.claude.com/docs/en/costs.md) |

A documentação muda com frequência. Em dúvida sobre um recurso, confira a página oficial acima antes de agir.

### Recursos usados pelo framework

| Recurso | Como funciona (segundo a documentação) |
|---|---|
| Arquivo de instruções | O Claude Code lê `CLAUDE.md`. Também lê `AGENTS.md`, **mas só quando não existe nenhum `CLAUDE.md`** (nem `CLAUDE.local.md`) na pasta de trabalho ou acima dela. Leitura direta do `AGENTS.md` exige v2.1.277 ou mais nova. |
| Importação `@arquivo` | Dentro do `CLAUDE.md`, a linha `@AGENTS.md` carrega o arquivo junto. Caminhos relativos valem a partir do arquivo que importa; vai até 4 níveis de profundidade. |
| Regras por pasta | `.claude/rules/*.md` guarda regras por assunto; com o campo `paths` a regra só carrega quando o agente mexe naqueles arquivos. |
| Memória automática | O Claude anota sozinho o que aprende com as correções. Entra na sessão só o começo do `MEMORY.md` (até 200 linhas ou 25 KB). |
| Skills | `.claude/skills/<nome>/SKILL.md` cria o comando `/<nome>`. Os antigos `.claude/commands/` continuam funcionando; skill de mesmo nome vence. |
| Hooks | Scripts que rodam antes ou depois de uma ação (ex.: `PreToolUse`). Ficam em `settings.json`. |
| Modos de permissão | `default`, `acceptEdits`, `plan`, `auto`, `dontAsk` e `bypassPermissions`. |
| Subagentes | Existem, rodam em janela própria e **herdam o modelo da conversa** se nada for definido. O framework **não os recomenda para economizar** (ver seção 3). |

---

## 1. Carregar o framework

Forma recomendada: um `CLAUDE.md` na raiz que importa o `AGENTS.md`. Isso evita duas cópias das regras e funciona mesmo que o projeto tenha instruções próprias do Claude Code.

```markdown
# Instruções do Projeto — Claude Code

@AGENTS.md

As regras comuns a todos os agentes estão no AGENTS.md, importado acima.
Aqui ficam só as diretrizes exclusivas do Claude Code.
```

- Se o projeto **não tiver** `CLAUDE.md`, o Claude Code lê o `AGENTS.md` direto (v2.1.277+). Ao criar um `CLAUDE.md` ou `CLAUDE.local.md`, o `AGENTS.md` deixa de ser lido sozinho: importe-o com `@AGENTS.md`.
- Em divergência entre os dois arquivos, vale o `AGENTS.md` (Nível 3 sobre Nível 4).
- Mantenha cada `CLAUDE.md` abaixo de 200 linhas. Instrução que só vale para uma parte do código vai para `.claude/rules/` com `paths`.
- `CLAUDE.md` e memória são **contexto, não trava**: o agente pode errar. O que não pode acontecer em hipótese alguma precisa de hook ou regra de permissão (seção 5).
- Instruções pessoais não versionadas: `CLAUDE.local.md` (coloque no `.gitignore`).

### Como confirmar que carregou

1. Rode `/memory`: lista os arquivos de instrução carregados na sessão.
2. Rode `/doctor`: audita `CLAUDE.md`, `AGENTS.md`, regras, skills e configurações.
3. Pergunte: *"Qual é a regra R01 deste projeto e o que é o Nível 0 da precedência?"* O agente deve responder a partir do `AGENTS.md`.

---

## 2. Escolha de modelo e esforço

Quem escolhe o modelo é o **usuário**, com `/model <apelido>` antes de cada etapa. O agente **não troca de modelo sozinho**: ele recomenda o modelo da etapa e espera o usuário trocar. Ver [orientação de modelos](../modelos/MODELO-ORIENTACAO-ANTIGRAVITY.md) e a classificação de risco (`R0`–`R4`) do núcleo.

| Apelido | Uso recomendado |
|---|---|
| `opus` | Arquitetura, segurança, banco e migrações críticas, regras fiscais/financeiras, auditorias integrais, bug que resistiu a tentativas. |
| `sonnet` | Dia a dia: telas, rotas, regras de domínio, testes, documentação. |
| `haiku` | Tarefa mecânica: formatação, lint, organizar arquivos. |
| `fable` | Tarefas mais difíceis e mais longas, quando a conta oferece. Tem regras próprias de crédito de uso. |
| `opusplan` | Opus no modo de plano, depois Sonnet para executar. |

- Os apelidos apontam para a versão recomendada de cada momento e mudam com o tempo. Para fixar uma versão, use o nome completo ou as variáveis `ANTHROPIC_DEFAULT_*_MODEL`.
- Modelo padrão de novas sessões: `ANTHROPIC_DEFAULT_MODEL` (v2.1.236+) ou `/config`.
- **Esforço de raciocínio** (`/effort`): `low`, `medium`, `high`, `xhigh`, `max`. Os níveis variam por modelo. Por padrão, `medium` nos modelos mais novos da documentação. Suba para `high` quando a verificação importa (bug em código existente); `max` só para problema difícil, porque tende a pensar demais e gastar mais. Esforço também é gasto de cota.
- Janela de 1 milhão de tokens: variantes `sonnet[1m]` e `opus[1m]`, ou nativa nos modelos recentes. Janela maior não elimina o `/clear`.

---

## 3. Sessão, contexto e consumo

1. **`/clear`** ao fechar um bloco funcional já commitado. A continuidade entre sessões vem da Nota de Andamento e do Git, não do histórico da conversa. Use `/rename` antes, para achar a sessão depois.
2. **`/compact [foco]`** só no meio de uma tarefa longa e indivisível. Dá para orientar o que preservar, ex.: `/compact manter decisões e arquivos alterados`.
3. **`/usage`**: mostra o consumo da sessão e, em planos pagos, o que pesa nos limites, com recomendações (`f` aplica as que o Claude Code consegue). Os totais zeram no `/clear`. **`/context`** mostra o que ocupa a janela. Para ver o gasto fixo do projeto, use `/tokens`.
4. Reduza o carregamento inicial: `CLAUDE.md` curto, regras com `paths`, instruções raramente usadas em skills (que só carregam quando chamadas), servidores MCP só os necessários.
5. **Sem subagentes para economizar.** A documentação os apresenta como forma de isolar tarefas verbosas e de usar modelos mais baratos, mas cada subagente abre janela própria, repete instruções e envia as próprias chamadas. Neste framework a economia vem de **trocar o modelo à mão por etapa** e de sessões curtas. Se o usuário pedir subagente de forma expressa, siga o pedido e avise que o gasto sobe.
6. Entre etapas de um roteiro: o usuário dá `/clear`, ajusta o modelo com `/model <apelido>` e cola a frase-padrão de retomada.

---

## 4. Skills e comandos

Procedimentos reutilizáveis ficam em `.claude/skills/<nome>/SKILL.md` (por projeto) ou `~/.claude/skills/` (pessoal). A pasta dá o nome do comando.

```text
.claude/
├── settings.json          # permissões e hooks do projeto (versionado)
├── settings.local.json    # ajustes pessoais (fora do Git)
├── rules/                 # regras por assunto, opcionais
├── hooks/
│   └── proteger-git.mjs   # exemplo de script de trava
└── skills/
    └── auditoria-integral/
        └── SKILL.md       # /auditoria-integral (somente leitura)
```

Campos úteis do cabeçalho (*frontmatter*) do `SKILL.md`, segundo a documentação:

| Campo | Efeito |
|---|---|
| `description` | Diz ao Claude quando usar a skill. Fica no contexto desde o início; mantenha curta. |
| `disable-model-invocation: true` | A skill só roda quando o usuário digita `/nome`. **Use em qualquer skill com efeito colateral** (commit, publicar, apagar). |
| `user-invocable: false` | Só o Claude chama; some do menu `/`. |
| `allowed-tools` | Ferramentas liberadas sem pergunta enquanto a skill roda. Conceda o mínimo. |
| `model`, `effort` | Modelo e esforço do turno em que a skill é chamada com `/nome`. Serve para fixar `haiku` numa skill mecânica. |

Nenhuma skill tem autorização para commit na `main` ou deploy (Nível 6 do `AGENTS.md`).

---

## 5. Travas: hooks e permissões

**Permissões** (`permissions` em `settings.json`, regras `allow`, `ask`, `deny`) são aplicadas pelo Claude Code, e não pelo modelo. Prefira `deny` para o que nunca deve ocorrer (ler `.env`, `git push --force`). Os arquivos de configuração, do mais amplo ao mais restrito: usuário (`~/.claude/settings.json`), projeto (`.claude/settings.json`), projeto local (`.claude/settings.local.json`) e política gerenciada da organização.

**Modos de permissão:** o framework parte do modo `default` (pergunta antes de agir). `plan` serve para analisar sem editar. `acceptEdits`, `auto`, `dontAsk` e sobretudo `bypassPermissions` reduzem as perguntas: só com autorização expressa do Proprietário, e `bypassPermissions` nunca em projeto com dado sensível ou produção (`R3`/`R4`).

**Hooks** rodam código antes ou depois das ações. Para travar, use `PreToolUse`:

1. Saída com código **2** bloqueia a ação (nos eventos que podem bloquear). Código 0 libera. Qualquer outro código (ou falha do script) **não bloqueia**, na maioria dos eventos.
2. Para trava de verdade, coloque `"onFailure": "block"` no hook (v2.1.295+): se o script quebrar ou estourar o tempo, a ação é bloqueada (*fail-closed*).
3. Exemplo de uso no framework (`proteger-git.mjs`): bloquear commit direto na `main`, `push --force`, `--no-verify` e leitura de `.env`.
4. Confira os hooks ativos com `/hooks`. O agente **nunca** desativa, edita ou contorna hook ou permissão por conta própria (Cláusula Pétrea 1 e Salvaguardas do `AGENTS.md`).

---

## 6. Fechamento de sessão

1. `git status`: nada solto, nenhum arquivo temporário ou segredo.
2. Commit da etapa em Conventional Commits, quando o usuário pedir.
3. **Protocolo Proporcional de Encerramento**: formato curto para tarefa pontual, completo para entrega funcional.
4. Entregue a frase exata de retomada, para a próxima sessão começar com `/clear`.
