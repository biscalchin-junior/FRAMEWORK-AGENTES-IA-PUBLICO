# MANUAL OPERACIONAL PARA OPENAI CODEX E ECOSSISTEMA OPENAI

> **Status:** Adaptador Técnico Especializado (Nível 4)
> **Destinatários:** OpenAI Codex (CLI, extensão de IDE e app) e agentes baseados na OpenAI API.
> **Fonte Central:** governança, regras R01–R12, níveis de precedência, autonomia e padrões de Git ficam no `AGENTS.md`, que o Codex lê sozinho. Este manual só trata do que é exclusivo do Codex.

---

## FICHA TÉCNICA

| Item | Especificação |
|---|---|
| **Ferramenta** | OpenAI Codex (CLI, extensão de IDE, app). Versões citadas são as exigidas por cada recurso, segundo a documentação. |
| **Conferido em** | 05/12/2026, **conforme a documentação oficial. Não testado na máquina**, salvo o que traz a marca "(testado)". |
| **Fonte oficial** | A documentação do Codex fica hoje em `learn.chatgpt.com` (os endereços antigos de `developers.openai.com/codex` redirecionam): [AGENTS.md](https://developers.openai.com/codex/guides/agents-md) · [Configuração](https://developers.openai.com/codex/config-basic) · [Modelos](https://developers.openai.com/codex/models) · [Comandos `/`](https://developers.openai.com/codex/cli/slash-commands) · [Aprovações e segurança](https://developers.openai.com/codex/agent-approvals-security) · [Regras](https://developers.openai.com/codex/rules) · [Hooks](https://developers.openai.com/codex/hooks) · [Skills](https://developers.openai.com/codex/skills) · [Subagentes](https://developers.openai.com/codex/subagents) · [Memórias](https://developers.openai.com/codex/memories) |

A documentação muda com frequência. Em dúvida sobre um recurso, confira a página oficial antes de agir.

### Recursos usados pelo framework

| Recurso | Como funciona (segundo a documentação) |
|---|---|
| `AGENTS.md` | Lido sozinho. **Desce** da raiz do projeto (normalmente a raiz do Git) até a pasta de trabalho, um arquivo por pasta (`AGENTS.override.md`, depois `AGENTS.md`, depois nomes alternativos configurados). Arquivos mais próximos vêm depois e prevalecem. Global: `~/.codex/AGENTS.md`. |
| Limite de instruções | Para de juntar arquivos ao chegar em `project_doc_max_bytes` (32 KiB por padrão). |
| `@arquivo` | Sem importação documentada. |
| Skills | Mesmo formato do Claude Code (pasta com `SKILL.md`, `name` e `description`). Projeto: `.agents/skills/` em cada pasta da pasta atual até a raiz do repositório. Usuário: `~/.agents/skills/`. Administrador: `/etc/codex/skills`. Chamar com `$nome` ou pela lista `/skills`. |
| Hooks | `PreToolUse` (e outros) em `.codex/hooks.json` ou `~/.codex/hooks.json`. **Só rodam depois de revisados e confiados** (`/hooks`). |
| Regras de comando (`.rules`) | Arquivos em `rules/` ao lado da configuração (ex.: `~/.codex/rules/default.rules`); decisões `allow`, `prompt`, `forbidden`; vale a mais restritiva (`forbidden` > `prompt` > `allow`). |
| Sandbox e aprovação | `sandbox_mode` e `approval_policy`; sandbox por sistema operacional (Windows, macOS, Linux). |
| Modelos | `/model` no CLI, `-m` na linha de comando, seletor no app e na extensão. |
| Subagentes | Existem, mas **gastam mais tokens**. O framework **não os recomenda para economizar** (seção 3). |
| Memórias | **Desligadas por padrão**; guardam recall local, não regra. |

---

## 1. Carregar o framework

O `AGENTS.md` do projeto já basta: o Codex o carrega sem importação. Não crie arquivo extra só para repetir o `AGENTS.md`.

- **Desce, não sobe.** Quem manda é a ordem raiz → pasta atual. Um `AGENTS.md` numa subpasta só vale quando o Codex é iniciado ali (ou abaixo). Em projeto com subprojetos, inicie o Codex na pasta certa.
- **Limite de 32 KiB** somados; o `AGENTS.md` do framework fica bem abaixo, mas o projeto consumidor que acumula instruções pode estourar. Parte do que passar do limite é cortado sem aviso: mantenha o essencial no começo.
- Em divergência entre arquivos de níveis diferentes do framework, vale o `AGENTS.md` (Nível 3 sobre Nível 4).
- `AGENTS.md` e memórias são **contexto, não trava**. O que não pode acontecer em hipótese alguma precisa de gancho, regra `forbidden` ou sandbox (seção 5).
- Para clientes que usam direto a API OpenAI, o conteúdo do `AGENTS.md` precisa ser injetado no *system message* do wrapper; preserve os níveis de precedência (plataforma e host sempre no Nível 0).

### Como confirmar que carregou

1. Rode `codex --ask-for-approval never "Liste as fontes de instrução que você carregou."` (como indica a documentação). O Codex deve citar o `AGENTS.md`. Dentro de uma sessão, `/status` mostra modelo, política de aprovação, pastas graváveis e o contexto restante.
2. Pergunte: *"Qual é a regra R06 deste repositório e quais são as Cláusulas Pétreas de Autonomia?"* O agente deve responder a partir do `AGENTS.md` (R06 é Segurança por Padrão; as cláusulas pétreas são as seis do `AGENTS.md`).

---

## 2. Escolha de modelo e esforço

Quem escolhe o modelo é o **usuário**, antes de cada etapa. O agente **não troca de modelo sozinho**: ele recomenda o modelo da etapa e espera. Ver [orientação de modelos](../modelos/MODELO-ORIENTACAO-ANTIGRAVITY.md) e a classificação de risco (`R0`–`R4`) do núcleo.

- **Onde trocar:** `/model` no CLI (também ajusta o esforço), `codex -m <modelo>` ao iniciar, ou o seletor sob a caixa de mensagem no app e na extensão.
- **Nomes mudam; escolha pelo nível.** Em 05/12/2026 a documentação indica a família GPT-6.2/6.x:

| Etapa (risco do núcleo) | Faixa recomendada | Exemplo hoje |
|---|---|---|
| `R3`/`R4`, arquitetura, segurança, migração, bug entre serviços, auditoria integral | Modelo mais capaz | `gpt-6.2-astra` |
| `R1`/`R2`, dia a dia: telas, rotas, testes, documentação | Modelo intermediário | `gpt-6.2-sol` |
| Tarefa mecânica, repetitiva, de alto volume | Modelo leve | `gpt-6-luna` |

- **Esforço de raciocínio:** comece no padrão e suba quando a tarefa pede planejamento ou análise mais profunda; esforço maior demora mais e usa mais tokens.
- **Janela de contexto no Codex:** padrão de 272 mil tokens (Astra) e 500 mil (Sol); dá para aumentar com `model_context_window` no `config.toml`. Janela grande não elimina o `/new`.
- **Modo Ultra** (no app): usa subagentes para acelerar tarefa grande. Fica fora da recomendação do framework pelo mesmo motivo da seção 3.
- `/fast` liga ou desliga a camada rápida quando o modelo oferece uma; ela pode custar mais créditos. Use só com decisão do usuário.

---

## 3. Sessão, contexto e consumo

1. **`/new`** (conversa nova na mesma sessão) ou **`/clear`** (limpa a tela e começa de novo) ao fechar um bloco funcional já commitado. A continuidade vem da Nota de Andamento e do Git; `/resume` retoma sessão antiga, se precisar.
2. **`/compact`** só no meio de tarefa longa e indivisível: resume a conversa visível para liberar tokens.
3. **Consumo:** `/status` mostra o uso de tokens e o contexto restante da sessão; `/usage` mostra o uso da conta (diário, semanal, acumulado). Para o gasto fixo do projeto, use `/tokens` (seção 4).
4. **Reduza o carregamento inicial:** `AGENTS.md` curto, instruções raramente usadas em skills (só carregam quando chamadas), só os servidores MCP necessários.
5. **Sem subagentes para economizar.** A documentação diz que, como cada subagente faz o próprio trabalho de modelo e ferramentas, esses fluxos **consomem mais tokens** que uma execução comparável com um agente só. Eles só rodam quando o usuário pede ou quando instruções do `AGENTS.md`/skill pedem; o framework não pede. Se o usuário pedir de forma expressa, siga e avise que o gasto sobe.
6. **Memórias** são opcionais (ver `/memories` e a documentação). Regra obrigatória fica no `AGENTS.md`, nunca só em memória.
7. Entre etapas de um roteiro: o usuário abre conversa nova, ajusta o modelo e cola a frase-padrão de retomada.

---

## 4. Comandos do framework no Codex (F-16)

Os 7 comandos (`triagem`, `conformidade`, `adotar`, `escopo`, `iniciar-projeto`, `conectores`, `tokens`) são instalados no Codex sem conversão: o Codex lê o mesmo `SKILL.md` do Claude Code.

1. **Instalação:** o instalador do framework (`instalar.ps1` / `instalar.sh`, ver [`INSTALAR.md`](../INSTALAR.md)) copia os comandos para `~/.agents/skills/` quando acha o Codex no computador (pasta `~/.codex` ou comando `codex`), ou com `--ferramentas codex`.
2. **Uso:** digite `$triagem` (ou abra a lista com `/skills`). Reinicie o Codex se o comando não aparecer.
3. **Diferenças em relação ao Claude Code:**
   - O `/escopo` não liga o modo de planejamento sozinho; segue a regra escrita nele (nenhuma edição antes da aprovação escrita). O usuário pode usar o `/plan` do Codex, que propõe um plano antes da implementação.
   - As janelas de aprovação do Codex vêm em inglês: o aviso em português continua obrigatório.
   - O `conectores` só lista e sugere aqui; altera configuração apenas no Claude Code.
4. **`/tokens`:** roda aqui desde o pacote 0.11.0 (**ainda não testado no Codex**). A parte própria dele é lida de `skills/tokens/codex.md`; ele estima e pede o número da ferramenta (`/status`, `/usage`) em vez de medir sozinho.
5. **Skills do projeto com efeito colateral** (commit, publicar, apagar): para impedir que o Codex as chame sozinho, use `policy: allow_implicit_invocation: false` em `agents/openai.yaml` dentro da skill; a chamada explícita `$nome` continua valendo. (O padrão é `true`.)

---

## 5. Travas: sandbox, aprovação, regras e gancho

### 5.1. Sandbox e aprovação (o que o próprio Codex aplica)

- **Sandbox** (`sandbox_mode`): `read-only`, `workspace-write` e `danger-full-access`. **Aprovação** (`approval_policy`): quando o Codex pergunta antes de agir (sair da sandbox, usar rede, rodar fora do conjunto confiável).
- Predefinição "Auto" da documentação: `--sandbox workspace-write --ask-for-approval on-request`: lê, edita e roda comandos na pasta de trabalho sozinho; pede aprovação para editar fora dela ou usar rede. `/permissions` troca o modo na sessão, inclusive para `read-only` (conversar ou planejar sem alterar nada).
- O framework parte desse modo. `danger-full-access` e `--dangerously-bypass-approvals-and-sandbox` só com autorização expressa do Proprietário, e nunca em projeto com dado sensível ou produção (`R3`/`R4`).
- A política `untrusted` foi **aposentada** e pode impedir o Codex de iniciar se ainda estiver numa configuração: troque por `on-request` (a documentação traz o caminho para manter o rigor).
- **Configuração do projeto** (`.codex/config.toml`, hooks e regras do projeto) **só carrega se o projeto for confiável**. Projeto não confiável roda só com a configuração do usuário.
- **Windows:** o sandbox usa MXC, com modos antigos de reserva; no WSL2 usa o sandbox do Linux. A extensão do VS Code aceita `chatgpt.runCodexInWindowsSubsystemForLinux`.
- **Regras de comando (`.rules`):** `prefix_rule(pattern=[...], decision="forbidden")` bloqueia sem perguntar; `prompt` pergunta sempre; `allow` roda fora da sandbox sem perguntar. Use `forbidden` para o que nunca deve ocorrer (ex.: `git push --force`).

### 5.2. Bloqueio de arquivos de senha (gancho `PreToolUse`)

O Claude Code barra a leitura de `.env`, chaves e dumps por uma lista em `.claude/settings.json`. No Codex, o equivalente é um **gancho**:

- O `/iniciar-projeto`, quando o projeto usa Codex, cria `.codex/hooks.json`, que chama o script `.agents/hooks/bloquear-segredos.ps1` (Windows, campo `commandWindows`) ou `.sh` (Mac/Linux). O script barra comandos de terminal que citem `.env`, `.env.*` (menos `.env.example`), `*.pem`, `*.key`, `*.dump`, `*.sqlite`, e a exclusão de volumes do Docker.
- **Como o gancho bloqueia:** pela documentação, `permissionDecision: "deny"` (ou o formato antigo `"decision": "block"`), ou saída com código 2 e o motivo em `stderr`. Texto puro no `stdout` é ignorado.
- **Caminho relativo funciona (testado):** no Windows, abra o Codex na raiz do projeto, pois o comando do gancho usa caminho relativo. No Mac/Linux, o comando acha a raiz pelo git. Conferido em 01/12/2026 (extensão do Codex no VS Code, Windows, projeto aberto na raiz), ao contrário do Antigravity.
- **O gancho só vale depois que o usuário o revisa e confia nele**, e de novo quando o arquivo muda. No Codex de terminal: `/hooks`. Na extensão do VS Code: **Codex Settings → Hooks**, botão **Trust** na linha do gancho e interruptor ligado (o aviso "Hooks run outside of the sandbox and may be unsafe" é genérico). Digitar `/hooks` no chat da extensão **não** abre essa tela: vira mensagem para o agente (testado em 01/12/2026). Até lá, a proteção é **só por instrução** (regra de segredos do `AGENTS.md`).
- **Como conferir sem risco:** peça ao agente para rodar no terminal `Test-Path .env.teste` (deve vir "bloqueado pelo gancho") e `Test-Path AGENTS.md` (deve responder True). Pedir "mostre o .env" não testa o gancho: o agente recusa antes, pela regra do `AGENTS.md`, sem rodar comando (testado em 01/12/2026). O teste usa arquivo inexistente porque, se o gancho falhar, o Codex provavelmente deixa o comando seguir: a documentação descreve que um gancho com campo não suportado é marcado como falho e a chamada **continua**.
- **Limites:** a documentação diz que os ganchos são "uma proteção útil, não uma fronteira completa de bloqueio": alguns caminhos especializados podem não passar por eles, ferramentas MCP de leitura e ferramentas hospedadas ficam fora, e uma busca no projeto inteiro pode passar pelo `.env` sem citá-lo. Para o que **nunca** pode ocorrer, some a regra `forbidden` e a sandbox.
- O agente **nunca** desativa, edita ou contorna gancho, regra ou sandbox por conta própria (Cláusula Pétrea 1 e Salvaguardas do `AGENTS.md`).

---

## 6. Fechamento de sessão

1. `git status`: nada solto, nenhum arquivo temporário ou segredo.
2. Commit da etapa em Conventional Commits, quando o usuário pedir.
3. **Protocolo Proporcional de Encerramento**: formato curto para tarefa pontual, completo para entrega funcional.
4. Entregue a frase exata de retomada, para a próxima conversa começar limpa.
