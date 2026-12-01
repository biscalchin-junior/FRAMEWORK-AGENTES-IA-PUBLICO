# Como usar o framework num projeto

Este guia leva uns 10 minutos de leitura. Ele diz **o que o framework é**, **qual comando usar primeiro** e **o que fazer em cada situação**. Para entender cada comando em detalhe, veja o [COMANDOS.md](./COMANDOS.md). Para entender **como o framework funciona por dentro**, veja o [COMO-FUNCIONA.md](./COMO-FUNCIONA.md). Para **instalar os comandos no seu computador**, veja o [INSTALAR.md](../INSTALAR.md).

> **Aviso honesto.** O framework e os comandos são recentes e foram testados em poucos projetos. Os resultados são um bom ponto de partida, não uma sentença. A decisão final é sempre sua.

## O que é o framework, em 5 linhas

1. É um conjunto de regras de trabalho para o assistente de IA (Claude Code, Google Antigravity ou OpenAI Codex) seguir no seu projeto.
2. As regras evitam que o assistente invente, mexa no que não foi pedido ou comece a trabalhar sem combinar o que será feito.
3. O framework tem **três tamanhos** ("perfis"): Enxuto (o mínimo), Padrão e Completo (o mais rigoroso). Projeto pequeno e sem risco pede o mínimo. Projeto com login, dinheiro ou dados de pessoas pede mais.
4. Você não precisa decorar nada: os **comandos** guiam o caminho.
5. Duas ideias valem para qualquer tamanho: **tudo que é novo vai para o fim de uma fila**, e **nada é feito antes de o escopo ser aprovado por você**.

## O que você precisa saber antes

- Os comandos se digitam na conversa da ferramenta, começando por uma barra. Exemplo: `/triagem`. **No Codex, troque a barra por `$`:** `$triagem`.
- **Abra a ferramenta dentro da pasta do projeto.** Os comandos olham a pasta onde você está.
- Os comandos precisam estar **instalados no seu computador** (5 minutos, uma vez só). Veja o passo 0, logo abaixo.
- Muitos comandos só **olham** o projeto e nunca mudam nada. Quando um comando vai **gravar** algum arquivo, ele mostra o que pretende gravar e espera o seu "sim".
- Pode haver uma janela de confirmação em inglês. O Claude explica em português, antes, o que vai fazer. Leia o texto antes de aceitar.
- Cada comando funciona melhor numa **conversa nova**. Para abrir uma, use `/clear`.

## Passo 0: instalar os comandos (uma vez só)

Se ao digitar `/` (no Codex, `$`) você **não** vê `/triagem` e os outros 4 comandos, instale-os primeiro: baixe o framework com `git clone` e rode o instalador (`instalar.ps1` no Windows, `instalar.sh` no Mac ou Linux). O passo a passo completo, com o que fazer se algo falhar, está no [INSTALAR.md](../INSTALAR.md).

Na primeira vez, a ferramenta pode pedir permissão (numa janela em inglês) para **ler** a pasta do framework. É só leitura: pode aceitar.

## Qual é o seu caso?

### Caso A: projeto novo, pasta vazia (ou sem os arquivos `CLAUDE.md` e `AGENTS.md`)

| Passo | O que fazer | Para quê |
|---|---|---|
| 1 | Digite `/iniciar-projeto` | Monta a base de orientações e a fila de trabalho. Faz algumas perguntas e cria vários arquivos. |
| 2 | Digite `/triagem` (conversa nova) | Recomenda o perfil que serve ao projeto (como ele ainda não tem código, a `/triagem` faz as perguntas a você). Você decide. |
| 3 | Siga o perfil decidido | Para cada ideia ou funcionalidade, use `/escopo` **antes** de começar. |

### Caso B: projeto que já existe e já tem os arquivos `CLAUDE.md` e `AGENTS.md`

| Passo | O que fazer | Para quê |
|---|---|---|
| 1 | Digite `/triagem` | Olha o projeto, sem mexer, e recomenda o perfil. Você decide. |
| 2 | Abra uma **conversa nova** e digite `/conformidade` | Mede o que o projeto já cumpre do perfil e o que falta. Só olha e gera um relatório. |
| 3 | Abra outra **conversa nova** e digite `/adotar` | Transforma o que falta em até cerca de 6 tarefas na fila do projeto. |
| 4 | Para cada tarefa da fila, digite `/escopo` | Fecha o que será feito antes de começar. |
| 5 | Depois de fazer as tarefas, rode `/conformidade` de novo | Confirma se a falta acabou. Dizer "já fiz" não basta. |

### Caso C: você só tem uma ideia nova num projeto que já usa o framework

Digite `/escopo` e descreva a ideia. Não comece por código. Se for um erro óbvio, ajuste de texto ou de aparência, não precisa: faça direto.

## Mapa de uma olhada

```
Projeto novo ........ /iniciar-projeto  ->  /triagem  ->  /escopo (a cada ideia)

Projeto existente ... /triagem  ->  /conformidade  ->  /adotar  ->  /escopo (a cada tarefa)
                                         ^                                |
                                         |________ nova /conformidade ____|
                                                   (confirma que fechou)
```

## O que esperar de cada resposta

- **Perguntas:** o comando pode perguntar. Responda "não sei" quando for verdade: isso é aceito e deixa o resultado mais cuidadoso, nunca mais relaxado.
- **Provas:** os resultados vêm com a **prova** (de qual arquivo saiu a resposta). Se uma resposta não tiver prova, ela deve ser tratada como "não sei".
- **Recomendação, não ordem:** `/triagem` recomenda; quem decide é você.
- **Códigos sempre explicados:** todo código (A-08, fato 7, risco R3) vem com o nome ao lado, e toda decisão pedida diz do que se trata, por que importa e o que acontece se você não fizer nada. Os relatórios gravados abrem com a legenda dos códigos. Detalhes no [COMANDOS.md](./COMANDOS.md).
- **Mensagem "v0, não calibrada":** significa que a ferramenta ainda está sendo afinada. Não é erro.
- **Custo:** se quiser ver quanto a conversa gastou, digite `/cost`.

## Se algo der errado

| O que aconteceu | O que fazer |
|---|---|
| O comando não aparece ou diz que não existe | Os comandos ainda não foram instalados neste computador, ou a ferramenta precisa ser reaberta. Veja o [INSTALAR.md](../INSTALAR.md). |
| O comando parou e pediu outra coisa antes | Faça o que ele pediu (por exemplo, rodar `/triagem` antes de `/conformidade`). Ele não pula etapas. |
| Apareceu uma janela de confirmação em inglês | Leia o texto em português que o Claude escreveu logo antes. Se não entender ou não concordar, recuse: ele só mostra o resultado na tela, sem gravar. |
| Você recusou uma gravação e ficou na dúvida | Tudo bem. Nada foi gravado. Peça para ele mostrar o resultado de novo ou rode o comando outra vez. |
| O resultado parece errado | Não "dê um jeito" no resultado. Anote o que parece errado e fale com quem cuida do framework. |
| Algo mencionou senhas, chaves ou arquivos `.env` | Os comandos nunca leem o conteúdo desses arquivos; só avisam que existem. Se aparecer um aviso grave, trate como urgente. |

## Regras que valem sempre

- **Ideia nova vai para o fim da fila.** Ela só passa na frente se houver perda de dinheiro ou de dados, vazamento entre pessoas, sistema fora do ar ou prazo de terceiro.
- **Sem escopo aprovado, nada é implementado.**
- **Nenhum comando faz commit ou publica nada por você.**
- **Cada tarefa tem a sua conversa.** Terminou uma tarefa, abra outra conversa (`/clear`).

---

*Conferido em 30/11/2026 com o pacote de comandos 0.5.0, tabela de perfis 0.9.0 e checklist de conformidade 0.7.0. Se os comandos mudarem, este guia fica desatualizado até ser revisado.*
