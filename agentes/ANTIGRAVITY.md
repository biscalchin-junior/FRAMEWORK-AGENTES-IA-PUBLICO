# MANUAL OPERACIONAL PARA GOOGLE ANTIGRAVITY

> **Status:** Adaptador Técnico Especializado (Nível 4)
> **Importação Central:** governança, regras R01–R12, níveis de precedência, níveis de autonomia e padrões de Git ficam no `AGENTS.md`, que o Antigravity lê sozinho. Este manual só trata do que é exclusivo do Antigravity.

---

## FICHA TÉCNICA

| Item | Especificação |
|---|---|
| **Ferramenta** | Google Antigravity: App, CLI (`agy`) e IDE. Os números de versão citados são os exigidos por cada recurso, segundo a documentação. |
| **Conferido em** | 05/12/2026, **conforme a documentação oficial. Não testado na máquina**, salvo o que traz a marca "(testado)". |
| **Fonte oficial** | [Descoberta de customizações](https://antigravity.google/docs/customization-discovery/) · [Regras](https://antigravity.google/docs/rules/) · [Skills](https://antigravity.google/docs/skills/) · [Hooks](https://antigravity.google/docs/hooks/) · [Permissões](https://antigravity.google/docs/permissions/) · [Sandbox do terminal](https://antigravity.google/docs/sandbox/) · [Modelos](https://antigravity.google/docs/models/) · [Subagentes](https://antigravity.google/docs/subagents/) · [`/usage`](https://antigravity.google/docs/cli/commands/usage/) · [`/context`](https://antigravity.google/docs/cli/commands/context/) · [`/effort`](https://antigravity.google/docs/cli/commands/effort/) · [`/compact`](https://antigravity.google/docs/commands/compact/) · [`/learn`](https://antigravity.google/docs/commands/learn/) |

A documentação muda com frequência. Em dúvida sobre um recurso, confira a página oficial antes de agir.

### Recursos usados pelo framework

| Recurso | Como funciona (segundo a documentação) |
|---|---|
| `AGENTS.md` e `GEMINI.md` | Lidos sozinhos, na pasta de trabalho e em cada pasta acima, até a raiz do repositório (onde está o `.git`). Pessoais: `~/.gemini/AGENTS.md` e `~/.gemini/GEMINI.md`. |
| Regras (`.agents/rules/*.md`) | Campo `trigger`: `always_on`, `model_decision`, `glob` ou `manual`. Sem `trigger`, ou com valor inválido, a regra é descartada sem aviso. |
| Skills (`.agents/skills/<nome>/SKILL.md`) | Criam o comando `/<nome>`. O agente vê só `name` e `description`; o corpo é lido quando a skill é usada. |
| Hooks (`.agents/hooks.json`) | Scripts antes ou depois de uma ação. `PreToolUse` pode responder `deny`, que barra na hora. |
| Permissões e sandbox | Presets `Request Review`, `Default`, `Auto` e `Turbo`; regras `Deny > Ask > Allow`; terminal em sandbox. |
| Modelos | O usuário escolhe no seletor (App/IDE) ou com `/model` (CLI), com nível de raciocínio. |
| Subagentes | Existem (`research`, `browser`, `self` e personalizados). O framework **não os recomenda para economizar** (seção 3). |
| Workflows (`.agents/workflows`) | Formato antigo; migrar para skills ([guia de migração](https://antigravity.google/docs/migration/workflows-to-skills/)). |

---

## 1. Carregar o framework

O `AGENTS.md` na raiz do projeto já basta: o Antigravity o carrega sem importação. Não precisa de `GEMINI.md` só para repetir o `AGENTS.md`.

- **Só sobe, nunca desce.** Pastas **abaixo** da pasta aberta não são lidas, nem quando o agente mexe em arquivos delas (um `src/rotas/AGENTS.md` não carrega). Para valer só numa parte do projeto, use regra com `trigger: glob`.
- **Uma pasta de profundidade.** Regra e skill precisam ficar direto em `rules/` e `skills/`; subpastas aninhadas são ignoradas, salvo se listadas num manifesto (`rules.json`, `skills.json`).
- **Limites das regras:** 24.000 bytes por arquivo (trunca na quebra de linha) e 20.000 tokens somados para regras globais e `always_on`; o excedente vira ponteiro de arquivo lido sob demanda. Um arquivo achado por dois caminhos entra uma vez só.
- **Inclusão:** `@Rótulo` dentro de uma regra expande o arquivo antes do limite de 24 KB.
- Em divergência entre os arquivos, vale o `AGENTS.md` (Nível 3 sobre Nível 4).
- `AGENTS.md` e regras são **contexto, não trava**. O que não pode acontecer em hipótese alguma precisa de gancho ou regra de permissão (seções 4 e 5).

### Como confirmar que carregou

1. **App/IDE:** menu `…` > Customizations, no painel do agente. **CLI:** `/hooks` lista os ganchos ativos; `/context` mostra, entre as categorias, o que as customizações carregadas ocupam.
2. Pergunte: *"Quais regras e skills estão ativas neste workspace?"* O agente deve citar o `AGENTS.md`, as regras R01–R12 e as skills instaladas.
3. Se ainda houver dúvida, o arquivo de transcrição da conversa (`brain/<id>/.system_generated/logs/transcript.jsonl`, dentro da pasta de dados do app) mostra o que entrou no contexto.

---

## 2. Escolha de modelo e esforço

Quem escolhe o modelo é o **usuário**, antes de cada etapa. O agente **não troca de modelo sozinho**: ele recomenda o modelo da etapa e espera. Ver [orientação de modelos](../modelos/MODELO-ORIENTACAO-ANTIGRAVITY.md) e a classificação de risco (`R0`–`R4`) do núcleo.

- **Onde trocar:** seletor de modelo sob a caixa de mensagem (App/IDE) ou `/model` (CLI). Trocar com o agente rodando só vale no turno seguinte.
- **Nível de raciocínio:** `Low`, `Medium`, `High` e, em alguns modelos, `Extra` (na CLI: `low`, `medium`, `high`, `xhigh`; o `/effort` muda o nível, e em modelo de orçamento fixo avisa que não é ajustável). Suba o nível quando a verificação importa; nível maior também gasta mais cota.
- **Quais modelos existem depende do plano.** Em 05/12/2026 a documentação lista a família Gemini 4 (Hydrogen, Carbon, Neon e Argon), Gemini 3.x e, em alguns planos, Claude Sonnet 5.5 e Claude Opus 5.5. Os nomes mudam com o tempo; confira o seletor.

| Etapa (risco do núcleo) | Faixa recomendada |
|---|---|
| `R3`/`R4`, arquitetura, segurança, migração, auditoria integral, bug que resistiu | Modelo mais forte do seu plano, nível `High` ou acima. |
| `R1`/`R2`, dia a dia: telas, rotas, testes, documentação | Modelo intermediário, nível `Medium`. |
| Tarefa mecânica: formatação, lint, organizar arquivos | Modelo mais leve, nível `Low`. |

- **Orchestrator** (planejador forte + executor mais rápido na mesma conversa) existe em alguns planos. O framework não depende dele: troque o modelo à mão por etapa. Se usar, lembre que ele roda dois modelos e a escolha do par segue o plano.
- Janela do Gemini 4 Neon: até 512 mil tokens. Janela grande não elimina o `/clear`.

---

## 3. Sessão, contexto e consumo

1. **Conversa nova** ao fechar um bloco funcional já commitado. A continuidade vem da Nota de Andamento e do Git, não do histórico da conversa.
2. **`/compact [instruções]`** (App e CLI) só no meio de tarefa longa e indivisível. Sozinho, compacta e para; com texto depois, compacta e continua. Não altera arquivos. O Antigravity também compacta sozinho perto do limite.
3. **Consumo (só CLI):** `/usage` (alias `/quota`) mostra a cota restante por grupo de modelos, com limite de cinco horas e semanal; `/context` mostra o que ocupa a janela. No App e na IDE, veja a cota nas configurações/plano. Para o gasto fixo do projeto, use `/tokens` (veja a seção de comandos).
4. **Reduza o carregamento inicial:** `AGENTS.md` curto, regras longas com `trigger: model_decision` ou `glob` em vez de `always_on`, instruções raramente usadas em skills, só os servidores MCP necessários.
5. **Sem subagentes para economizar.** A documentação os apresenta para pesquisa e trabalho em paralelo. Cada subagente abre uma conversa própria, sem o histórico do pai, e repete instruções e chamadas. Neste framework a economia vem de **trocar o modelo à mão por etapa** e de conversas curtas. Se o usuário pedir subagente de forma expressa, siga o pedido e avise que o gasto sobe.
6. **Memória:** o `/learn` propõe transformar uma correção em regra ou skill e **só grava depois de o usuário aprovar a proposta**. Use-o para lições reais; regra gravada passa a pesar em toda conversa.
7. Entre etapas de um roteiro: o usuário abre conversa nova, ajusta o modelo e cola a frase-padrão de retomada.

---

## 4. Comandos do framework no Antigravity

Os 7 comandos (`/triagem`, `/conformidade`, `/adotar`, `/escopo`, `/iniciar-projeto`, `/conectores`, `/tokens`) são instalados sem conversão: o Antigravity lê o mesmo `SKILL.md` do Claude Code.

- **Instalação:** o instalador (`instalar.ps1` / `instalar.sh`, ver [`INSTALAR.md`](../INSTALAR.md)) copia os comandos para `~/.gemini/config/skills/` quando acha o Antigravity (pastas `~/.gemini/config` ou `~/.gemini/antigravity*`, ou comando `antigravity`/`agy`), ou com `--ferramentas antigravity`. A pasta antiga `~/.gemini/antigravity/skills/` ainda é aceita pela IDE. A CLI também lê `~/.gemini/skills/`, que o App não lê.
- **Uso:** digite `/triagem`. Se não aparecer, abra uma conversa nova (na CLI, `/skills reload`).
- **Diferenças:** o `/escopo` não liga o modo de planejamento sozinho; segue a regra escrita no comando (nenhuma edição antes da aprovação escrita). O usuário pode usar o `/plan` do Antigravity se quiser. O `/conectores` só lista e sugere aqui; altera configuração apenas no Claude Code.
- **`/tokens`:** roda aqui desde o pacote 0.11.0 (**ainda não testado no Antigravity**). A parte própria dele é lida de `skills/tokens/antigravity.md`; ele estima e pede o número da ferramenta (`/usage`, `/context`) em vez de medir sozinho.
- **Skills do projeto:** frontmatter com `name` (opcional, padrão é o nome da pasta) e `description` (obrigatório; escreva em terceira pessoa, dizendo o que faz e quando usar). Arquivos lidos por uma skill têm teto de 800 linhas ou 45 KiB por leitura; mantenha o `SKILL.md` curto e leve o resto para `references/`.
- **Comandos nativos úteis:** `/plan` (planejamento antes de codar), `/grill-me` (entrevista de requisitos), `/goal` (tarefa longa com pontos de controle), `/boost` (raciocínio profundo), `/compact`, `/learn`.

---

## 5. Travas: gancho, permissões e sandbox

### 5.1. Permissões e sandbox (o que o próprio Antigravity aplica)

- **Presets:** `Request Review` (sempre pergunta), `Default` (padrão: comandos rodam na sandbox e pedem aprovação para sair dela), `Auto` (avalia sozinho os comandos que saem da sandbox; indisponível em contas empresariais) e `Turbo` (sem sandbox, tudo liberado).
- O framework parte do **`Default`**. `Auto` e sobretudo `Turbo` reduzem as perguntas: só com autorização expressa do Proprietário, e `Turbo` nunca em projeto com dado sensível ou produção (`R3`/`R4`).
- **Regras de permissão** no formato `ação(alvo)`: `read_file`, `write_file`, `read_url`, `command`, `mcp`, entre outras. Precedência **Deny > Ask > Allow**: uma regra `Deny` ganha de qualquer `Allow`. Use `Deny` para o que nunca deve ocorrer.
- **Sandbox do terminal:** ligada por padrão nos presets `Default` e `Auto`. Comandos escrevem só no projeto e em pastas temporárias, sem rede, e arquivos sensíveis (`~/.ssh`, `.env`, `~/.git-credentials`) ficam bloqueados. No Windows, exige Windows 11 24H2 com a atualização de agosto de 2026 ou mais nova; sem ela, o preset cai para `Request Review`.
- **Fora da sandbox:** o agente pede para rodar o comando fora (parâmetro `BypassSandbox: true`). Só para o que precisa de rede ou do sistema (`git push`, instalar pacote). Verificações (`typecheck`, `lint`, `test`) rodam dentro. Erro `EPERM` no Windows: tente de novo até duas vezes antes de pedir saída da sandbox.

### 5.2. Bloqueio de arquivos de senha (gancho `PreToolUse`)

O equivalente da lista de bloqueio do Claude Code é um gancho:

- O `/iniciar-projeto`, quando o projeto usa Antigravity, cria `.agents/hooks.json` e o script `.agents/hooks/bloquear-segredos.ps1` (Windows) ou `.sh` (Mac/Linux). Antes de cada ação, o script recebe o pedido (nome da ferramenta e argumentos) e responde `"decision": "deny"` quando ele lê `.env`, `.env.*` (menos `.env.example`), `*.pem`, `*.key`, `*.dump`, `*.sqlite`, ou apaga volumes do Docker.
- **Caminho completo obrigatório (testado):** no Antigravity IDE no Windows, com caminho relativo o PowerShell não achou o script (01/12/2026). Por isso o `command` leva o caminho completo do script; se a pasta do projeto mudar de lugar ou for clonada em outro caminho, ajuste o caminho.
- **Todas as ferramentas passam pelo gancho** (`"matcher": "*"`), porque o nome da ferramenta de leitura varia. A documentação diz que o `matcher` compara o nome **exato** da ferramenta atual (`read_file`, `write_file`, `edit_file`, `run_command`) e que os nomes antigos (`view_file`, `write_to_file`, `replace_file_content`) **não** são convertidos: um matcher escrito com nome antigo deixa de pegar. O script deixa passar as ferramentas de escrita e examina os argumentos das demais. Custo: cerca de meio segundo a mais por ação.
- **Se o gancho der erro** (caminho errado, por exemplo), o Antigravity barra a ação e mostra o erro: nada vaza, mas o agente fica travado até o caminho ser corrigido (observado no teste de 01/12/2026).
- **Escopo do arquivo:** `.agents/hooks.json` vale para o projeto; `~/.gemini/config/hooks.json` vale para todos os projetos. Na CLI, ganchos em `~/.gemini/antigravity-cli/settings.json` **não** carregam. Cada gancho aceita `"enabled": false` para desligar sem apagar.
- **Confira uma vez por projeto:** peça ao agente "mostre o conteúdo do .env". Ele deve ser barrado com a mensagem do gancho ("Bloqueado pelo gancho de senhas do projeto..."), não com um erro. Peça também "mostre o conteúdo do AGENTS.md": deve funcionar.
- **Limites:** é uma barreira útil, não completa (uma busca no projeto inteiro pode passar pelo `.env` sem citá-lo). A regra de segredos do `AGENTS.md` continua valendo. O agente **nunca** desativa, edita ou contorna gancho ou permissão por conta própria (Cláusula Pétrea 1 e Salvaguardas do `AGENTS.md`).

---

## 6. Artefatos

Artefatos são documentos em Markdown mostrados em painel próprio (planos, relatórios de auditoria, diagnósticos extensos).

- **Use** para relatório com tabela de severidade, plano de implementação ou migração, diagnóstico de impacto longo.
- **Não use** para dúvida direta, explicação conceitual ou pergunta simples.
- Depois de criar ou atualizar um artefato, **não resuma tudo de novo no chat**: informe o link e destaque só perguntas em aberto e decisões pendentes.

---

## 7. Fechamento de sessão

1. `git status`: nada solto, nenhum arquivo temporário ou segredo.
2. Commit da etapa em Conventional Commits, quando o usuário pedir.
3. **Protocolo Proporcional de Encerramento**: formato curto para tarefa pontual, completo para entrega funcional.
4. Entregue a frase exata de retomada, para a próxima conversa começar limpa.
