# MANUAL OPERACIONAL PARA GEMINI CLI E GEMINI.MD

> **Status:** Adaptador Técnico Especializado (Nível 4)
> **Hierarquia:** este arquivo especializa as regras operacionais para o Gemini CLI. Governança, regras R01–R12, níveis de precedência e autonomia e padrões de Git ficam no `AGENTS.md`. Este manual só trata do que é exclusivo do Gemini CLI.

---

## FICHA TÉCNICA

| Item | Especificação |
|---|---|
| **Ferramenta** | Gemini CLI (`gemini`), de código aberto. Não confundir com o Google Antigravity (outro manual: [ANTIGRAVITY.md](./ANTIGRAVITY.md)). |
| **Conferido em** | 05/12/2026, **conforme a documentação oficial. Não testado na máquina.** O instalador do framework **não** cobre o Gemini CLI (seção 4). |
| **Fonte oficial** | [Arquivos `GEMINI.md`](https://geminicli.com/docs/cli/gemini-md) · [Configuração](https://geminicli.com/docs/reference/configuration) · [Comandos](https://geminicli.com/docs/reference/commands) · [Seleção de modelo](https://geminicli.com/docs/cli/model) · [Hooks](https://geminicli.com/docs/hooks) · [Política (policy engine)](https://geminicli.com/docs/reference/policy-engine) · [Skills](https://geminicli.com/docs/cli/skills) · [Subagentes](https://geminicli.com/docs/core/subagents) · [Pastas confiáveis](https://geminicli.com/docs/cli/trusted-folders) · [Sandbox](https://geminicli.com/docs/cli/sandbox) · [Cache de tokens](https://geminicli.com/docs/cli/token-caching) · [Checkpoints](https://geminicli.com/docs/cli/checkpointing) |

A documentação muda com frequência. Em dúvida sobre um recurso, confira a página oficial antes de agir.

> **Correções em relação à versão anterior deste manual:** o Gemini CLI **tem** ganchos (*hooks*), skills e subagentes nativos, e a documentação que o manual citava (API do Gemini) não descrevia a ferramenta. O comando `gemini chat --debug` não foi confirmado e saiu.

### Recursos usados pelo framework

| Recurso | Como funciona (segundo a documentação) |
|---|---|
| `GEMINI.md` | Lido sozinho: global em `~/.gemini/GEMINI.md`; da pasta de trabalho e das pastas acima; e **sob demanda** (*just-in-time*) quando uma ferramenta acessa uma pasta, subindo até uma raiz confiável. O rodapé mostra quantos arquivos de contexto carregaram. |
| `AGENTS.md` | **Não é lido sozinho.** Entra por importação (`@./AGENTS.md` dentro do `GEMINI.md`) ou pela configuração `context.fileName` (aceita lista, ex.: `["AGENTS.md", "GEMINI.md"]`). |
| Importação `@arquivo` | Caminhos relativos ou absolutos, dentro do `GEMINI.md`. |
| Skills | `.gemini/skills/` ou o alias `.agents/skills/` (projeto); `~/.gemini/skills/` ou `~/.agents/skills/` (usuário). O alias `.agents` vence dentro do mesmo nível. Só `name` e `description` entram no contexto; ao ativar, o usuário **confirma**. |
| Hooks | `BeforeTool`, `AfterTool`, `BeforeAgent` e outros, em `settings.json`. Podem bloquear. |
| Política (policy engine) | Regras em TOML, `deny`/`ask`/`allow`, por ferramenta e prefixo de comando. |
| Modos de aprovação | `default`, `autoEdit`, `plan` (somente leitura) e `yolo`. |
| Subagentes | **Ligados por padrão**; o agente principal delega sozinho. O framework **não os recomenda para economizar** (seção 3). |
| Sandbox | **Desligado por padrão**; liga com `-s`, `GEMINI_SANDBOX` ou `tools.sandbox`. |

---

## 1. Carregar o framework

O Gemini CLI procura `GEMINI.md`, não `AGENTS.md`. Forma recomendada: um `GEMINI.md` na raiz que importa o `AGENTS.md`, evitando duas cópias das regras.

```markdown
# Instruções Operacionais do Projeto — Gemini CLI

@./AGENTS.md

As regras comuns a todos os agentes estão no AGENTS.md, importado acima.
Aqui ficam só as diretrizes exclusivas do Gemini CLI.
```

Alternativa sem criar `GEMINI.md`: em `.gemini/settings.json`, `{ "context": { "fileName": ["AGENTS.md", "GEMINI.md"] } }`. (O padrão da configuração é indefinido; ao definir a lista, ela vale para todos os arquivos de contexto.)

- Em divergência entre os arquivos, vale o `AGENTS.md` (Nível 3 sobre Nível 4).
- Todo o contexto carregado é concatenado e enviado **a cada pedido**: mantenha `GEMINI.md` e `AGENTS.md` curtos.
- `GEMINI.md` e memória são **contexto, não trava**. O que não pode acontecer em hipótese alguma precisa de política ou gancho (seção 5).
- `/init` gera um `GEMINI.md` inicial a partir da pasta; revise antes de aceitar.

### Como confirmar que carregou

1. O rodapé do Gemini CLI mostra o número de arquivos de contexto carregados.
2. `/memory show` exibe o contexto concatenado exatamente como vai ao modelo; `/memory reload` refaz a leitura.
3. Pergunte: *"Quais são os 3 Níveis de Autonomia e a regra R03 definidos na governança deste projeto?"* O agente deve citar os níveis (Permitida, Condicionada e Obrigatória) e que a R03 exige evidência ("Sem evidência é hipótese").

---

## 2. Escolha de modelo

Quem escolhe o modelo é o **usuário**. O agente **não troca de modelo sozinho**: ele recomenda o modelo da etapa e espera. Ver [orientação de modelos](../modelos/MODELO-ORIENTACAO-ANTIGRAVITY.md) e a classificação de risco (`R0`–`R4`) do núcleo.

- **Onde trocar:** `/model` (abre o seletor) ou `--model` ao iniciar.
- **Opções do seletor:** **Auto (Gemini 3)**, **Auto (Gemini 2.5)** e **Manual**. A documentação recomenda o Auto, em que o sistema escolhe entre Pro e Flash conforme a tarefa. Em 05/12/2026 os modelos listados são `gemini-3-pro-preview`, `gemini-3-flash-preview`, `gemini-2.5-pro` e `gemini-2.5-flash`. Os nomes mudam; confira o seletor.

| Etapa (risco do núcleo) | Faixa recomendada |
|---|---|
| `R3`/`R4`, arquitetura, segurança, migração, auditoria integral, bug que resistiu | **Manual** em modelo Pro. |
| `R1`/`R2`, dia a dia: telas, rotas, testes, documentação | **Auto** ou Flash. |
| Tarefa mecânica, resposta simples e rápida | Flash ou Flash-Lite. |

- **Atenção:** `/model` e `--model` **não mudam o modelo dos subagentes**; relatórios de uso podem mostrar outros modelos mesmo com a sua escolha.
- A janela de contexto é grande, mas **janela ampla não é licença para desperdício**: ler só o módulo relevante, guiado por `docs/INDICE-DOCUMENTACAO-E-ROTEAMENTO.md` (no projeto consumidor).

---

## 3. Sessão, contexto e consumo

1. **`/clear`** (zera a conversa e a tela) ao fechar um bloco funcional já commitado. A continuidade vem da Nota de Andamento e do Git. `/resume` retoma sessão antiga e gerencia checkpoints manuais de conversa.
2. **`/compress`** só no meio de tarefa longa e indivisível: troca todo o contexto por um resumo. A compressão automática dispara por padrão com 50% de uso (`model.compressionThreshold`).
3. **Consumo:** `/stats` mostra as estatísticas da sessão e, quando há cache, os tokens economizados. O cache de tokens só existe com **chave de API** (Gemini API ou Vertex AI); **não** existe para login com conta Google (OAuth). Para o gasto fixo do projeto, não há `/tokens` instalado aqui (seção 4): peça ao agente uma estimativa pelo `/stats`.
4. **Reduza o carregamento inicial:** `GEMINI.md`/`AGENTS.md` curtos, instruções raramente usadas em skills, só as extensões e servidores MCP necessários.
5. **Sem subagentes para economizar.** A documentação os apresenta como forma de poupar o contexto principal, mas cada um roda em contexto próprio, com modelo próprio (que o `/model` não controla), e o agente principal **delega sozinho** quando a tarefa casa. Neste framework a economia vem de escolher o modelo à mão por etapa e de sessões curtas. Para desligar: `{ "experimental": { "enableAgents": false } }` em `settings.json`; **só com autorização do usuário** (é mudança de configuração). Se o usuário pedir subagente de forma expressa (`@nome`), siga e avise que o gasto sobe.
6. **`/plan`** muda para o modo de planejamento (somente leitura) e mostra o plano gerado.
7. Entre etapas de um roteiro: o usuário dá `/clear`, ajusta o modelo e cola a frase-padrão de retomada.

---

## 4. Comandos do framework no Gemini CLI

**Não confirmado e não instalado.** O instalador do framework (`instalar.ps1` / `instalar.sh`, ver [`INSTALAR.md`](../INSTALAR.md)) não tem alvo para o Gemini CLI. A documentação diz que o Gemini CLI lê skills no mesmo formato (`SKILL.md`) em `~/.agents/skills/`, a mesma pasta em que o instalador põe os comandos do Codex; logo, os 7 comandos (`triagem`, `conformidade`, `adotar`, `escopo`, `iniciar-projeto`, `conectores`, `tokens`) **podem** aparecer no Gemini CLI quando o Codex está instalado. **Isso não foi testado.**

- **Como chamar:** o Gemini CLI ativa a skill quando a tarefa casa com a `description`, e antes **pede sua confirmação**, mostrando a pasta a que ela terá acesso. `/skills` lista e liga/desliga (padrão no escopo do usuário; `--scope workspace` para o projeto).
- **Não assuma** que `/escopo` ou `/tokens` funcionem aqui como no Claude Code. Sem skill carregada, siga o fluxo escrito no `AGENTS.md`: escopo aprovado por escrito antes de implementar.

---

## 5. Travas: modos, política, gancho e sandbox

O framework **não instala** trava de segredos para o Gemini CLI. O que existe, segundo a documentação:

- **Modos de aprovação:** o framework parte do `default` (a maioria das ferramentas de escrita pede confirmação). `plan` serve para analisar sem editar. `autoEdit` e sobretudo `yolo` reduzem as perguntas: só com autorização expressa do Proprietário, e `yolo` nunca em projeto com dado sensível ou produção (`R3`/`R4`).
- **Política (policy engine):** arquivos `.toml` em `~/.gemini/policies/` (todos são combinados). Exemplo da documentação que bloqueia `rm -rf`:

  ```toml
  [[rule]]
  toolName = "run_shell_command"
  commandPrefix = "rm -rf"
  decision = "deny"
  priority = 100
  ```

  A regra de maior prioridade que casa com a chamada decide. Use `deny` para o que nunca deve ocorrer.
- **Ganchos:** em `settings.json` (projeto: `.gemini/settings.json`; usuário: `~/.gemini/settings.json`; sistema: `/etc/gemini-cli/settings.json`). `BeforeTool` com `matcher` (expressão regular do nome da ferramenta) pode bloquear. **Regras de saída:** código **2** bloqueia (o `stderr` vira o motivo); código **0** lê o JSON do `stdout` (`{"decision": "deny"}` bloqueia); **qualquer outro código só avisa e a ação segue** (falha não bloqueia). O `stdout` só pode ter o JSON; texto solto quebra a leitura e a ação é liberada. O Gemini CLI memoriza o nome e o comando de ganchos do projeto: se mudarem (ex.: após `git pull`), o gancho vira "novo, não confiável" e avisa antes de rodar. Gerencie com `/hooks`. Consulte os nomes exatos das ferramentas na documentação antes de escrever o `matcher`.
- **Pastas confiáveis:** com `security.folderTrust.enabled`, a primeira execução numa pasta pergunta se confia nela; pasta não confiada abre em modo restrito ("safe mode"). `/permissions` gerencia a confiança.
- **Sandbox:** desligado por padrão. Ligue com `-s`, `GEMINI_SANDBOX=true|docker|podman|sandbox-exec|runsc|lxc` ou `tools.sandbox` no `settings.json`.
- **Checkpoints:** desligados por padrão; ligue em `general.checkpointing` no `settings.json` (o `--checkpointing` foi removido na v0.11.0). `/restore` volta os arquivos ao estado anterior a uma ferramenta.

**Segredos:** sem política nem gancho configurados, a proteção de `.env`, chaves e dumps é **só por instrução** (regra de segredos do `AGENTS.md`). Se o projeto usa Gemini CLI com dado sensível, proponha ao usuário uma regra `deny` de política ou um gancho `BeforeTool` (peça autorização antes de criar). **Não testado**; a documentação trata ganchos e política como proteção útil, não como fronteira completa. O agente **nunca** desativa, edita ou contorna política, gancho ou sandbox por conta própria (Cláusula Pétrea 1 e Salvaguardas do `AGENTS.md`).

---

## 6. Fechamento de sessão

1. `git status`: nada solto, nenhum arquivo temporário ou segredo.
2. Commit da etapa em Conventional Commits, quando o usuário pedir.
3. **Protocolo Proporcional de Encerramento**: formato curto para tarefa pontual, completo para entrega funcional.
4. **Evidência:** inspecione as saídas reais dos comandos locais antes de concluir e cite os dados concretos no resumo final.
5. Entregue a frase exata de retomada, para a próxima sessão começar com `/clear`.
