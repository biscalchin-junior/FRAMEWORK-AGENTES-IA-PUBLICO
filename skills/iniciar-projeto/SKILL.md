---
name: iniciar-projeto
description: Aplica ao projeto atual o padrão de orientações do framework. Cria CLAUDE.md, AGENTS.md, docs/ (PENDENCIAS, ja-implementado, historico-de-mudancas, licoes-aprendidas), skills retomar-sessao e fechar-sessao, .claude/settings.json com bloqueio de segredos e o trecho do .gitignore. Usar ao começar um projeto novo, quando a pasta não tem CLAUDE.md/AGENTS.md, ou quando o usuário pedir "aplicar as orientações", "padrão de projeto" ou /iniciar-projeto.
---

# Iniciar projeto com o padrão do framework

> **Pasta do framework (preenchida na instalação):** `{{PASTA_DO_FRAMEWORK}}`
> Se a linha acima ainda mostrar chaves duplas em vez de um caminho, a instalação não foi feita: **pare** e peça ao usuário para rodar o instalador do framework (`instalar.ps1` no Windows ou `instalar.sh` no Mac/Linux, ver `INSTALAR.md`). Todos os arquivos do framework citados abaixo ficam dentro dessa pasta.
> **Versão desta skill:** pacote de comandos 0.4.0 (v0, não calibrada).

Modelo em `{{PASTA_DO_FRAMEWORK}}/templates/projeto-novo/` (dentro da pasta do framework).

## Como falar de códigos (F-13; vale no chat e nos arquivos gravados)

O usuário decide pelo que entende. Código solto (A-26, B-15, fato 7, R3) não ajuda ninguém a decidir.

1. **Nenhum código sozinho no chat.** Todo código vem com o nome curto entre parênteses: "A-08 (arquivos de senha e chave fora do git)", "fato 7 (dado pessoal sensível)", "T3 (tema segredos)". Vale para itens A-xx, B-xx e I-xx, fatos, temas, achados, IDs da fila, riscos e regras. O nome sai do documento-fonte do framework (`profiles/CONFORMIDADE.md`, `profiles/PERFIS.md`, `core/CLASSIFICACAO-DE-RISCO.md`, `core/PRINCIPIOS.md`, a fila), **nunca de memória**. Se a fonte não tiver nome para o código, descreva em palavras e avise que falta o nome.
2. **Risco e regra não se confundem:** escreva sempre a palavra antes, "risco R3 (mexe em login, dado sensível ou dinheiro)" e "regra R03 (evidência obrigatória)".
3. **No resumo, o problema vem primeiro:** cada linha começa pelo que está errado e pelo efeito, e o código com nome vem depois, como referência para achar no relatório. Ex.: "Dá para tentar senhas sem limite no login, B-12 (limite de tentativas no login): parcial."
4. **Toda pergunta de decisão** traz, antes da pergunta, três linhas: **Do que se trata** (em palavras simples), **Por que importa** e **Se não fizer nada** (o que acontece). Depois vem a pergunta, com a recomendação.
5. **Arquivo gravado** (relatório, registro, linha de fila) mantém os códigos e abre com **"Legenda dos códigos"**: só os códigos usados nele, mas **todos**: inclusive os citados dentro da evidência e os do próprio projeto (regras, etapas, IDs da fila dele, com o nome tirado do documento do projeto), um por linha, com o nome curto da fonte. Código que não existe mais na fonte leva "(item retirado)".

## Passos

1. **Olhe a pasta antes.** Liste o que existe. **Nunca sobrescreva** arquivo existente: se já houver
   `CLAUDE.md`, `AGENTS.md`, `docs/...` ou `.claude/settings.json`, faça a fusão (acrescente as seções que
   faltam e preserve o conteúdo do projeto). Em caso de conflito real, pergunte.
2. **Copie o modelo** para a raiz do projeto, mantendo a estrutura:
   `CLAUDE.md` (já com a seção "Fila de trabalho e escopo"), `AGENTS.md`, `docs/*.md` (inclui `docs/fila.md`, a fila
   padrão de todo projeto), `.claude/settings.json`, `.claude/skills/retomar-sessao/`,
   `.claude/skills/fechar-sessao/`. Crie `.local/sessoes-ativas.md` com o modelo da skill `retomar-sessao`.
3. **`.gitignore`:** acrescente o conteúdo de `gitignore-trecho.txt` (sem duplicar linhas que já existem).
   Se não houver `.gitignore`, crie um.
4. **Preencha os `{{...}}`:**
   - `{{NOME_DO_PROJETO}}`: o nome da pasta, ou o que o usuário disser.
   - Se **já existe código**: analise o repositório (linguagens, frameworks, banco, scripts do
     `package.json`/equivalente, testes, CI, deploy) e preencha **só com o que o código confirma**. Liste os
     comandos reais de validação na tabela "Qualidade e testes".
   - Se a pasta está **vazia**: pergunte ao usuário, numa pergunta só, o objetivo e a stack pretendida. O que
     ele não souber ainda fica como `{{...}}` com a anotação "a definir", e as seções de deploy/branches ficam
     com "ainda não existe".
   - **Nunca invente**: seção sem informação confirmada continua marcada como pendente.
5. **Primeiro registro:** escreva uma entrada no topo de `docs/historico-de-mudancas.md` ("Projeto iniciado
   com o padrão de orientações") e, se faltou definir algo, itens em `docs/PENDENCIAS.md`.
6. **Git:** se a pasta não for repositório, **pergunte** antes de rodar `git init`. Não commite sem o usuário pedir.
7. **Relatório final** curto, com os campos ATIVIDADE / STATUS / ARQUIVOS ALTERADOS / TESTES / PRÓXIMO PASSO,
   listando os `{{...}}` que ficaram em aberto.

## Depois, conforme o projeto crescer

Crie skills por tema em `.claude/skills/`, no mesmo formato dos projetos maduros, para tirar peso do
`AGENTS.md` (que é lido em toda sessão): `mapa-do-codigo`, `mudancas-de-codigo` (checklist "mudou X,
verifique Y"), `seguranca`, `banco-de-dados`, `integracoes`, `testes`, `ambiente-e-deploy`,
`revisao-antes-do-push`. Cada projeto escolhe as que fazem sentido para ele.

## Melhorar o próprio modelo

Uma regra nova provou valor no seu projeto e serve para todos? Proponha-a ao framework por Pull Request
(veja `CONTRIBUTING.md`). Não altere o modelo do framework sem o usuário pedir.
