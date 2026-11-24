# Como instalar os comandos do framework no seu computador

Este guia leva uns 5 minutos. No fim, os 5 comandos do framework (`/iniciar-projeto`, `/triagem`, `/conformidade`, `/adotar` e `/escopo`) aparecem no seu Claude Code, em qualquer projeto.

Para saber **como usar** os comandos depois de instalados, leia o [COMO-USAR](./manual/COMO-USAR.md).

## O que você precisa ter antes

1. **Claude Code** instalado e funcionando (a ferramenta de IA que roda os comandos). Instruções do fabricante: <https://claude.com/claude-code>.
2. **Git** instalado (para baixar o framework). Para conferir, abra um terminal e digite `git --version`.
3. **Acesso ao repositório do framework** no GitHub. Se o repositório for privado, peça ao dono do framework para convidar você como colaborador e aceite o convite que chega por e-mail.

## Passo a passo

**Passo 1. Baixe o framework** (isto cria uma pasta nova com todo o framework dentro). Abra um terminal numa pasta de sua escolha e digite, trocando o endereço pelo que o dono do framework passou:

```
git clone <ENDEREÇO-DO-REPOSITÓRIO>
```

Se você fez um *fork* (uma cópia sua do framework no GitHub), use o endereço do **seu** fork.

**Passo 2. Entre na pasta que foi criada:**

```
cd FRAMEWORK-AGENTES-IA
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

Você deve ver uma lista como esta: `Instalados: /adotar, /conformidade, /escopo, /iniciar-projeto, /triagem`.

**Passo 4. Confira.** Feche e abra o Claude Code numa pasta de projeto qualquer e digite uma barra (`/`). Os 5 comandos devem aparecer na lista. Se não aparecerem, veja a tabela "Se algo der errado", logo abaixo.

**Passo 5. Teste.** Numa pasta de projeto, digite `/triagem`. O comando vai fazer perguntas sobre o projeto e recomendar um perfil. Não grava nada sem você aceitar.

## O que o instalador faz (e não faz)

- Copia os 5 comandos para a pasta de comandos do seu Claude Code (`.claude/skills`, dentro da sua pasta de usuário) e grava, dentro deles, o caminho da pasta onde você baixou o framework. **Por isso, não apague nem mude de lugar a pasta do framework.** Se mudar, rode o instalador de novo, de dentro da pasta nova.
- Só mexe nas pastas dos 5 comandos. **Não** apaga nada seu.
- Se você já tinha um comando com o mesmo nome, ele **não** substitui: avisa e pula. Para substituir de propósito, rode de novo com `-Forcar` (Windows) ou `--forcar` (Mac/Linux). Guarde uma cópia antes, se quiser.

## Permissões que o Claude Code pode pedir

Os comandos precisam **ler** arquivos da pasta do framework (as tabelas de perfis e o checklist), que fica fora do seu projeto. Por isso o Claude Code pode abrir uma janela, **em inglês**, pedindo permissão de leitura dessa pasta. Antes dela, o comando escreve em português o que vai fazer. É leitura apenas: pode aceitar.

## Como atualizar

Quando o dono do framework publicar melhorias:

1. Abra o terminal **dentro da pasta do framework**.
2. Digite `git pull`.
3. Rode o instalador de novo (o Passo 3). Ele atualiza os comandos que ele mesmo instalou.

## Como desinstalar

Dentro da pasta do framework:

- **Windows:** `powershell -ExecutionPolicy Bypass -File .\instalar.ps1 -Desinstalar`
- **Mac ou Linux:** `bash instalar.sh --desinstalar`

Só são removidos os comandos que o instalador criou. Os seus continuam no lugar.

## Se algo der errado

| O que aconteceu | O que fazer |
|---|---|
| O comando `git` não existe | Instale o Git (<https://git-scm.com>) e abra um terminal novo. |
| O `git clone` pede senha ou diz que não achou o repositório | Você ainda não tem acesso. Peça o convite ao dono do framework e aceite o e-mail do GitHub. |
| O Windows diz que "a execução de scripts está desabilitada" | Use exatamente o comando do Passo 3 (com `-ExecutionPolicy Bypass`). Ele libera só esta execução. |
| O instalador diz que não achou a pasta `skills` | Você não está dentro da pasta do framework. Digite `cd FRAMEWORK-AGENTES-IA` e tente de novo. |
| O instalador mostra "Pulados" | Você já tinha comandos com esses nomes. Se quiser trocar pelos do framework, rode de novo com `-Forcar` ou `--forcar`. |
| Os comandos não aparecem no Claude Code | Feche e abra o Claude Code. Se continuar, digite `/help` e veja se há aviso sobre a pasta de comandos. |
| O comando abre e diz que a "instalação não foi feita" | O texto do comando ainda tem um marcador sem caminho. Rode o instalador de novo, de dentro da pasta do framework. |
| O comando diz que não achou um arquivo do framework | A pasta do framework foi movida ou apagada. Baixe de novo e rode o instalador de dentro dela. |

## Fiz um fork e quero mudar os comandos

Pode. Os comandos ficam na pasta `skills/` do seu fork. Depois de alterar um deles, rode o instalador de novo para o Claude Code usar a sua versão. Para propor a mudança ao framework original, veja o [CONTRIBUTING](./CONTRIBUTING.md).

## O que já foi testado

- **Windows 11 (PowerShell 5.1):** instalação, atualização, pular comando existente e desinstalação testados em pasta de teste.
- **Git Bash no Windows (`instalar.sh`):** testado, com o mesmo resultado do PowerShell.
- **Mac e Linux de verdade:** **ainda não testado**. Se você usa Mac ou Linux e algo falhar, avise o dono do framework.
