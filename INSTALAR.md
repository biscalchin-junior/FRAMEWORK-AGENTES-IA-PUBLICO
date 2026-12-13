# Como instalar os comandos do framework no seu computador

Este guia leva uns 5 minutos. No fim, os 7 comandos do framework (`/iniciar-projeto`, `/triagem`, `/conformidade`, `/adotar`, `/escopo`, `/conectores` e `/tokens`) aparecem, em qualquer projeto, nas ferramentas de IA que você usa: **Claude Code**, **Google Antigravity** e **OpenAI Codex**. O `/tokens` foi testado só no Claude Code: no Codex e no Antigravity ele já roda, mas ainda não foi testado.

Para saber **como usar** os comandos depois de instalados, leia o [COMO-USAR](./manual/COMO-USAR.md).

## O que você precisa ter antes

1. **Pelo menos uma destas ferramentas de IA** instalada e funcionando: Claude Code (<https://claude.com/claude-code>), Google Antigravity (<https://antigravity.google>) ou OpenAI Codex (<https://developers.openai.com/codex>).
2. **Git** instalado (para baixar o framework). Para conferir, abra um terminal e digite `git --version`.
3. **Internet.** O repositório do framework é público no GitHub: não precisa de conta, convite nem senha para baixar.

## Passo a passo

**Passo 1. Baixe o framework** (isto cria uma pasta nova com todo o framework dentro). Abra um terminal numa pasta de sua escolha e digite:

```
git clone https://github.com/biscalchin-junior/FRAMEWORK-AGENTES-IA-PUBLICO.git
```

Se você fez um *fork* (uma cópia sua do framework no GitHub), use o endereço do **seu** fork; a pasta criada terá o nome do seu fork.

**Passo 2. Entre na pasta que foi criada:**

```
cd FRAMEWORK-AGENTES-IA-PUBLICO
```

**Passo 3. Rode o instalador.** Escolha o seu sistema:

- **Windows** (PowerShell):

  ```
  powershell -ExecutionPolicy Bypass -File .\instalar.ps1
  ```

- **Mac ou Linux** (terminal):

  ```
  bash instalar.sh
  ```

O instalador procura no computador quais das 3 ferramentas existem e instala só nelas. Você deve ver, para cada ferramenta achada, uma linha como esta: `Instalados: adotar, conectores, conformidade, escopo, iniciar-projeto, tokens, triagem`.

Para escolher na mão, acrescente ao comando `-Ferramentas "claude,codex"` (Windows) ou `--ferramentas claude,codex` (Mac/Linux). Os nomes aceitos são `claude`, `antigravity`, `codex` e `todas`.

**Passo 4. Confira.** Feche e abra a ferramenta numa pasta de projeto qualquer:

| Ferramenta | Como ver os comandos |
|---|---|
| Claude Code | Digite uma barra (`/`). Os 7 comandos aparecem na lista. |
| Antigravity | Digite uma barra (`/`). Se não aparecerem, abra uma conversa nova. |
| Codex | Digite `$` ou `/skills`. No Codex, o comando se chama com `$` no lugar da barra: `$triagem`. |

Se não aparecerem, veja a tabela "Se algo der errado", logo abaixo.

**Passo 5. Teste.** Numa pasta de projeto, digite `/triagem` (no Codex, `$triagem`). O comando vai fazer perguntas sobre o projeto e recomendar um perfil. Não grava nada sem você aceitar.

## O que o instalador faz (e não faz)

- Copia os 7 comandos para a pasta de comandos de cada ferramenta, dentro da sua pasta de usuário, e grava, dentro deles, o caminho da pasta onde você baixou o framework:

  | Ferramenta | Pasta de comandos |
  |---|---|
  | Claude Code | `.claude/skills` |
  | Antigravity | `.gemini/config/skills` |
  | Codex | `.agents/skills` |

  As pastas foram conferidas na documentação oficial de cada ferramenta em 30/11/2026. Se uma ferramenta mudar de pasta numa atualização e o comando sumir, avise o dono do framework.

- **Por isso, não apague nem mude de lugar a pasta do framework.** Se mudar, rode o instalador de novo, de dentro da pasta nova.
- Só mexe nas pastas dos 7 comandos. **Não** apaga nada seu.
- Se você já tinha um comando com o mesmo nome, ele **não** substitui: avisa e pula. Para substituir de propósito, rode de novo com `-Forcar` (Windows) ou `--forcar` (Mac/Linux). Guarde uma cópia antes, se quiser.

## Permissões que a ferramenta pode pedir

Os comandos precisam **ler** arquivos da pasta do framework (as tabelas de perfis, o checklist e a parte do `/tokens` de cada ferramenta), que fica fora do seu projeto. Por isso a ferramenta (Claude Code, Antigravity ou Codex) pode abrir uma janela, **em inglês**, pedindo permissão de leitura dessa pasta. Antes dela, o comando escreve em português o que vai fazer. É leitura apenas: pode aceitar.

## Como atualizar

Quando o dono do framework publicar melhorias:

1. Abra o terminal **dentro da pasta do framework**.
2. Digite `git pull`.
3. Rode o instalador de novo (o Passo 3). Ele atualiza os comandos que ele mesmo instalou.

## Como desinstalar

Dentro da pasta do framework:

- **Windows:** `powershell -ExecutionPolicy Bypass -File .\instalar.ps1 -Desinstalar`
- **Mac ou Linux:** `bash instalar.sh --desinstalar`

São removidos, nas 3 ferramentas, só os comandos que o instalador criou. Os seus continuam no lugar.

## Se algo der errado

| O que aconteceu | O que fazer |
|---|---|
| O comando `git` não existe | Instale o Git (<https://git-scm.com>) e abra um terminal novo. |
| O `git clone` pede senha ou diz que não achou o repositório | O endereço foi digitado errado. Copie o comando do Passo 1 de novo, exatamente como está. |
| O Windows diz que "a execução de scripts está desabilitada" | Use exatamente o comando do Passo 3 (com `-ExecutionPolicy Bypass`). Ele libera só esta execução. |
| O instalador diz que não achou a pasta `skills` | Você não está dentro da pasta do framework. Digite `cd FRAMEWORK-AGENTES-IA-PUBLICO` e tente de novo. |
| O instalador mostra "Pulados" | Você já tinha comandos com esses nomes. Se quiser trocar pelos do framework, rode de novo com `-Forcar` ou `--forcar`. |
| Os comandos não aparecem na ferramenta | Feche e abra a ferramenta (no Antigravity, abra uma conversa nova; no Codex, lembre que o comando é `$triagem`). No Claude Code, digite `/help` e veja se há aviso sobre a pasta de comandos. |
| O instalador diz que não achou nenhuma ferramenta | Ele procura as pastas de configuração e os comandos `claude`, `antigravity`/`agy` e `codex`. Diga em qual instalar: `-Ferramentas claude` (Windows) ou `--ferramentas claude` (Mac/Linux). |
| Instalou numa ferramenta que você não usa | Nada quebra. Para tirar, rode o desinstalador e instale de novo só nas que quiser, com `-Ferramentas`/`--ferramentas`. |
| O comando abre e diz que a "instalação não foi feita" | O texto do comando ainda tem um marcador sem caminho. Rode o instalador de novo, de dentro da pasta do framework. |
| O comando diz que não achou um arquivo do framework | A pasta do framework foi movida ou apagada. Baixe de novo e rode o instalador de dentro dela. |

## Fiz um fork e quero mudar os comandos

Pode. Os comandos ficam na pasta `skills/` do seu fork. Depois de alterar um deles, rode o instalador de novo para as ferramentas usarem a sua versão. Para propor a mudança ao framework original, veja o [CONTRIBUTING](./CONTRIBUTING.md).

## O que já foi testado

- **Windows 11 (PowerShell 5.1):** instalação nas 3 ferramentas, escolha com `-Ferramentas`, atualização, pular comando existente e desinstalação testados em pasta de teste (30/11/2026).
- **Git Bash no Windows (`instalar.sh`):** testado, com resultado idêntico ao do PowerShell (mesmos arquivos, byte a byte), e a detecção automática das ferramentas.
- **Antigravity e Codex no Windows 11:** instalação, `/iniciar-projeto` e `/triagem` testados no Antigravity; `$iniciar-projeto` e gancho de senhas testados no Codex (01/12/2026).
- **`/tokens` no Codex e no Antigravity:** **ainda não testado** em nenhum formato (terminal, editor ou programa). O que ele diz sobre essas duas ferramentas vem da documentação oficial lida em 05/12/2026.
- **Mac e Linux de verdade:** **ainda não testado**. Se você usa Mac ou Linux e algo falhar, avise o dono do framework.
