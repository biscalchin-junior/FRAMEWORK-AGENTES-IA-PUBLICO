---
name: iniciar-projeto
description: Cria no projeto as orientações padrão do framework (AGENTS.md, fila, docs e bloqueio de arquivos de senha). Usar em projeto sem CLAUDE.md nem AGENTS.md, ou quando pedirem /iniciar-projeto ou o padrão de projeto.
---

# Iniciar projeto com o padrão do framework

> **Pasta do framework (preenchida na instalação):** `{{PASTA_DO_FRAMEWORK}}`
> Se a linha acima ainda mostrar chaves duplas em vez de um caminho, a instalação não foi feita: **pare** e peça ao usuário para rodar o instalador do framework (`instalar.ps1` no Windows ou `instalar.sh` no Mac/Linux, ver `INSTALAR.md`). Todos os arquivos do framework citados abaixo ficam dentro dessa pasta.
> **Versão desta skill:** pacote de comandos 0.12.0 (v0, não calibrada).
> **Conforme a ferramenta (F-16):** este comando roda no Claude Code, no Google Antigravity e no OpenAI Codex. Para chamar: `/iniciar-projeto` no Claude Code e no Antigravity; `$iniciar-projeto` (ou pela lista `/skills`) no Codex. Onde o texto citar um recurso que a sua ferramenta não tem (modo de planejamento, janela de múltipla escolha, ferramenta com nome próprio), use o equivalente dela; se não houver, cumpra a regra com o que tiver (perguntas no chat, nenhuma edição antes da aprovação). O aviso de autorização em português vale em qualquer ferramenta: as janelas de confirmação de todas elas podem vir em inglês.

Modelo em `{{PASTA_DO_FRAMEWORK}}/templates/projeto-novo/` (dentro da pasta do framework).

## Como falar de códigos (F-13; vale no chat e nos arquivos gravados)

O usuário decide pelo que entende. Código solto (A-26, B-15, fato 7, R3) não ajuda ninguém a decidir.

1. **Nenhum código sozinho no chat.** Todo código vem com o nome curto entre parênteses: "A-08 (Segredos fora do repositório)", "fato 7 (Dado pessoal sensível)", "T4 (tema segredos)". Vale para itens A-xx, B-xx e I-xx, fatos, temas, achados, IDs da fila, riscos e regras. O nome sai do documento-fonte do framework (`profiles/CONFORMIDADE.md`, `profiles/PERFIS.md`, `core/CLASSIFICACAO-DE-RISCO.md`, `core/PRINCIPIOS.md`, a fila), **nunca de memória**, e é o **título** do código na fonte (ex.: o trecho em negrito da linha da tabela), **nunca um recorte da descrição** nem texto terminado em "…". Se a fonte não tiver título, resuma em até 8 palavras ou avise que falta o nome.
2. **Risco e regra não se confundem:** escreva sempre a palavra antes, "risco R3 (Auth, Dados Sensíveis, Pagamentos e Regras Críticas)" e "regra R03 (Evidência Obrigatória)".
3. **No resumo, o problema vem primeiro:** cada linha começa pelo que está errado e pelo efeito, e o código com nome vem depois, como referência para achar no relatório. Ex.: "Dá para tentar senhas sem limite no login, B-12 (Rate limiting em endpoints sensíveis): parcial."
4. **Toda pergunta de decisão** traz, antes da pergunta, três linhas: **Do que se trata** (em palavras simples), **Por que importa** e **Se não fizer nada** (o que acontece). Depois vem a pergunta, com a recomendação.
5. **Arquivo gravado** (relatório, registro, linha de fila) mantém os códigos e abre com **"Legenda dos códigos"**: só os códigos usados nele, mas **todos**: inclusive os citados dentro da evidência ou na nota da própria legenda e os do próprio projeto (regras, etapas, IDs da fila dele, com o nome tirado do documento do projeto), um por linha, com o nome curto da fonte. Uma faixa pode ir numa linha só (`regras R01–R12` — as 12 regras de conduta do framework; `ACH-01 a ACH-09` — achados deste relatório, título no quadro de achados). A nota de fontes diz que elas são **do FRAMEWORK-AGENTES-IA e não estão no projeto**, com a versão de cada documento (`core/` usa a do arquivo `VERSION` do framework). Código que não existe mais na fonte leva "(item retirado)".

## Passos

1. **Pergunte quais ferramentas o projeto vai usar** (uma pergunta só, várias respostas valem). Escreva a pergunta
   **por extenso no chat**, mesmo que a ferramenta tenha janela de escolha: as três opções (Claude Code, Google
   Antigravity, OpenAI Codex) e as três linhas de decisão (do que se trata, por que importa, se não fizer nada).
   Nunca responda só "aguardo sua escolha". Na recomendação, **inclua sempre as ferramentas que o projeto já usa**,
   pelas pastas que existem: `CLAUDE.md` ou `.claude/` = Claude Code; `.agents/hooks.json` = Antigravity;
   `.codex/` = Codex (`.agents/skills/` sozinho serve aos dois, então pergunte). Some a isso a ferramenta em que
   você está rodando. Sem resposta clara, pergunte de novo; não presuma.
2. **Olhe a pasta antes.** Liste o que existe. **Nunca sobrescreva** arquivo existente: se já houver
   `CLAUDE.md`, `AGENTS.md`, `docs/...`, `.claude/settings.json`, `.agents/hooks.json` ou `.codex/hooks.json`,
   faça a fusão (acrescente as seções e as regras que faltam e preserve o conteúdo do projeto). Em caso de
   conflito real, pergunte. **Uma pasta só (F-34):** rode `git worktree list`; havendo mais de uma pasta de
   trabalho, pergunte em qual gravar (padrão: a pasta em que a conversa abriu), nunca grave na pasta do ramo
   `main` e não repita nas outras.
3. **Copie do modelo o que é de todas as ferramentas**, mantendo a estrutura: `AGENTS.md` e `docs/*.md` (inclui
   `docs/fila.md`, a fila padrão de todo projeto). Crie `.local/sessoes-ativas.md` com o modelo da skill
   `retomar-sessao`.
4. **Copie só o que é das ferramentas escolhidas:**

   | Ferramenta | O que criar no projeto (a partir do modelo) |
   |---|---|
   | Claude Code | `CLAUDE.md`, `.claude/settings.json` (bloqueio de senhas), `.claude/skills/retomar-sessao/` e `.claude/skills/fechar-sessao/` |
   | Antigravity ou Codex (uma vez só, serve aos dois) | `.agents/skills/retomar-sessao/` e `.agents/skills/fechar-sessao/` (copie o `SKILL.md` de `.claude/skills/...` do modelo) e `.agents/hooks/bloquear-segredos.ps1` e `.sh` (o script do bloqueio de senhas) |
   | Antigravity | `.agents/hooks.json`, trocando `{{COMANDO_DO_GANCHO}}` pelo comando do sistema do usuário, **com o caminho completo do projeto entre aspas** (o Antigravity não roda o gancho a partir da pasta do projeto, então caminho relativo falha): Windows `powershell -NoProfile -ExecutionPolicy Bypass -File "<caminho completo do projeto>\.agents\hooks\bloquear-segredos.ps1"`; Mac ou Linux `bash "<caminho completo do projeto>/.agents/hooks/bloquear-segredos.sh"`. Dentro do JSON, as aspas viram `\"` e cada `\` vira `\\`. Confira que o JSON continua válido. |
   | Codex | `.codex/hooks.json` (já traz o comando do Windows e o do Mac/Linux) |

   **Sem Claude Code:** não crie `CLAUDE.md` nem `.claude/`. Leve o texto do `CLAUDE.md` do modelo (sem a
   linha `@AGENTS.md`) para o fim do `AGENTS.md`, numa seção "Fluxo combinado com o usuário", e tire do
   `AGENTS.md` a frase que manda ler o `CLAUDE.md`.
5. **`.gitignore`:** acrescente o conteúdo de `gitignore-trecho.txt` (sem duplicar linhas que já existem).
   Se não houver `.gitignore`, crie um. Os arquivos de `.agents/` e `.codex/` vão para o git (o bloqueio vale
   para quem clonar).
6. **Preencha os `{{...}}`:**
   - `{{NOME_DO_PROJETO}}`: o nome da pasta, ou o que o usuário disser.
   - Se **já existe código**: analise o repositório (linguagens, frameworks, banco, scripts do
     `package.json`/equivalente, testes, CI, deploy) e preencha **só com o que o código confirma**. Liste os
     comandos reais de validação na tabela "Qualidade e testes".
   - Se a pasta está **vazia**: pergunte ao usuário, numa pergunta só, o objetivo e as tecnologias pretendidas,
     no formato das perguntas de decisão (sem a palavra "stack"):
     > **Do que se trata:** em uma ou duas frases, o que o sistema vai fazer e para quem; e, se já souber, com
     > quais tecnologias (linguagem, framework, banco de dados).
     > **Por que importa:** vira a primeira linha do `AGENTS.md`, que todo agente lê no começo de cada conversa.
     > **Se não fizer nada:** fica marcado "a definir" e se decide depois, com o `/escopo`.
     > **Exemplo de resposta:** "Um app para anotar quanto custam as compras e comparar preços entre lojas.
     > Tecnologia: a definir."

     O que ele não souber ainda fica como `{{...}}` com a anotação "a definir", e as seções de deploy/branches
     ficam com "ainda não existe".
   - **Nunca invente**: seção sem informação confirmada continua marcada como pendente.
7. **Primeiro registro:** escreva uma entrada no topo de `docs/historico-de-mudancas.md` ("Projeto iniciado
   com o padrão de orientações", com as ferramentas escolhidas). O que faltou definir e precisa ser feito
   (ex.: escolher a tecnologia e onde roda, escopar a primeira versão, definir os comandos de teste e build) entra
   como item `aberto` em `docs/fila.md`, com risco e modelo sugeridos, **e não em `docs/PENDENCIAS.md`** (que
   guarda só nota de pausa, bloqueios e ideias ainda vagas). Não duplique o mesmo assunto nos dois arquivos.
   Edite e crie arquivos sempre pela ferramenta de edição do agente, nunca por script no terminal (`python`,
   `sed`, PowerShell, `cat >`); se uma trava ou confirmação barrar, pare e avise o usuário.
8. **Git:** se a pasta não for repositório, **pergunte** antes de rodar `git init`. Não commite sem o usuário pedir.
   Se ele pedir o primeiro commit, ele é o de início do projeto ("chore: projeto iniciado com o padrão de
   orientações"); a partir daí, **um item da fila por commit**, com o ID no título.
9. **Relatório final** curto, com os campos ATIVIDADE / STATUS / ARQUIVOS ALTERADOS / TESTES / PRÓXIMO PASSO,
   listando os `{{...}}` que ficaram em aberto **e o aviso do bloqueio de senhas de cada ferramenta escolhida**:
   - **Claude Code:** bloqueio pela lista de `.claude/settings.json`; vale na hora.
   - **Antigravity:** bloqueio pelo gancho `.agents/hooks.json`, que guarda o caminho completo do projeto: se a pasta
     mudar de lugar ou o projeto for clonado em outro caminho, ajuste o caminho no `command` (com o caminho errado, o
     Antigravity barra todas as ações do agente). Peça ao usuário para conferir uma vez: pedir
     ao agente "mostre o conteúdo do .env" deve ser barrado com a mensagem do gancho. Se não for barrado, o
     bloqueio **não está valendo** e ele deve avisar o mantenedor do framework.
   - **Codex:** bloqueio pelo gancho `.codex/hooks.json`, que **só passa a valer depois que o usuário revisa e
     confia nele** (e de novo sempre que o arquivo mudar). Onde: no Codex de terminal, o comando `/hooks`; na
     extensão do VS Code, **Codex Settings → Hooks**, botão **Trust** na linha do gancho e interruptor ligado
     (digitar `/hooks` no chat da extensão não funciona: vira mensagem para o agente). Até lá, a proteção é
     **só por instrução** (a regra escrita no `AGENTS.md`). O gancho cobre os comandos de terminal, que é como o
     Codex lê arquivos; ferramentas MCP de leitura ficam de fora. Abra o Codex na raiz do projeto (o comando do
     gancho no Windows usa caminho relativo). Para conferir sem risco, peça ao agente para rodar
     `Test-Path .env.teste` no terminal: deve vir a mensagem do gancho; `Test-Path AGENTS.md` deve responder True.
   - Em todas: é uma barreira útil, não completa (uma busca no projeto inteiro pode passar pelo `.env` sem
     citá-lo). A regra do `AGENTS.md` continua valendo.
10. **Termine com o bloco "O que você pode fazer agora"** (adaptando `/` ou `$` conforme a ferramenta usada, ex.: `$triagem` no Codex):
   - **Abrir conversa nova (`/clear`) e rodar `/triagem`** *(recomendado)* — para decidir o nível de regras do projeto (Enxuto, Padrão ou Completo). Depois da triagem, você vai para `/escopo` contar as telas e funcionalidades.
   - **Se já tiver código pronto na pasta:** depois da `/triagem`, rode `/conformidade` para medir o que falta no perfil escolhido.
   - **Se quiser só ajustar algum `{{...}}` pendente antes:** me diga aqui mesmo o que falta preencher nos arquivos criados.
   - **Opcional:** `/conectores`, para ver o que está ligado (conectores, pacotes, habilidades) e o projeto não usa, e desligar com a sua aprovação.
11. **Última linha (F-24):** toda resposta que encerra este comando, inclusive quando ele para antes do fim, termina, depois de tudo (até do bloco acima), com `Próxima tarefa: <descrição curta> — Modelo recomendado: <leve | intermediário | mais capaz> (<motivo curto>)`. **Mais capaz:** arquitetura, segurança, login, dinheiro, dado pessoal, banco de dados, produção ou erro que já resistiu a uma tentativa. **Intermediário:** o trabalho comum, inclusive `/iniciar-projeto`, `/adotar`, `/escopo`, `/conectores` e `/conformidade` nos perfis Padrão e Completo. **Leve:** leitura e checagem mecânica, como `/triagem` e `/conformidade` no perfil Enxuto.

## Depois, conforme o projeto crescer

Crie skills por tema em `.claude/skills/` (Claude Code) ou `.agents/skills/` (Antigravity e Codex), no mesmo formato dos projetos maduros, para tirar peso do
`AGENTS.md` (que é lido em toda sessão): `mapa-do-codigo`, `mudancas-de-codigo` (checklist "mudou X,
verifique Y"), `seguranca`, `banco-de-dados`, `integracoes`, `testes`, `ambiente-e-deploy`,
`revisao-antes-do-push`. Cada projeto escolhe as que fazem sentido para ele.

## Melhorar o próprio modelo

Uma regra nova provou valor no seu projeto e serve para todos? Proponha-a ao framework por Pull Request
(veja `CONTRIBUTING.md`). Não altere o modelo do framework sem o usuário pedir.
