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

Se ao digitar `/` (no Codex, `$`) você **não** vê `/triagem` e os outros 5 comandos, instale-os primeiro: baixe o framework com `git clone` e rode o instalador (`instalar.ps1` no Windows, `instalar.sh` no Mac ou Linux). O passo a passo completo, com o que fazer se algo falhar, está no [INSTALAR.md](../INSTALAR.md).

Na primeira vez, a ferramenta pode pedir permissão (numa janela em inglês) para **ler** a pasta do framework. É só leitura: pode aceitar.

## Qual é o seu caso?

### Caso A: projeto novo, pasta vazia (ou sem os arquivos `CLAUDE.md` e `AGENTS.md`)

| Passo | O que fazer | Para quê |
|---|---|---|
| 1 | Digite `/iniciar-projeto` | Monta a base de orientações e a fila de trabalho. Faz algumas perguntas e cria vários arquivos. |
| 2 | Digite `/triagem` (conversa nova) | Recomenda o perfil que serve ao projeto (como ele ainda não tem código, a `/triagem` faz as perguntas a você). Você decide. |
| 3 | Digite `/escopo` (conversa nova) | **Aqui você conta as telas, fluxos e funcionalidades** que quer criar. O assistente fecha a primeira versão com você e quebra os itens na fila (`docs/fila.md`). |
| 4 | Para cada item da fila | Use `/escopo` antes de implementar (bug óbvio, texto ou estilo dispensam escopo). |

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

### Caso D: o projeto carrega conectores e pacotes que você não usa

Digite `/conectores`, a qualquer momento. Ele mostra o que está ligado, quanto cada item foi usado e o que dá para desligar. Nada muda sem você escrever que aprova, e dá para religar depois. No Antigravity e no Codex ele só lista e sugere.

### Caso E: o projeto gasta token demais e você não sabe por quê

Digite `/tokens` (no Codex, `$tokens`), a qualquer momento. Ele aponta o que carrega no começo, o que as instruções mandam ler e o que entra sozinho no meio da conversa, com o que fazer e o que se perde. Não altera nada. Testado só no Claude Code: no Codex e no Antigravity ainda não.

## Mapa completo do processo (da esquerda para a direita)

> No OpenAI Codex, troque `/` por `$` (ex.: `$iniciar-projeto`, `$triagem`, `$escopo`). A qualquer momento fora da fila, você também pode chamar `/escopo` direto para uma ideia nova.

### 1. Do início até a fila pronta (`docs/fila.md`)

```mermaid
flowchart LR
    START(["Início na pasta do projeto"]):::user --> BASE{"Tem AGENTS.md ou CLAUDE.md?"}:::user

    %% Caminho A: Projeto novo
    BASE -- "Não (projeto novo)" --> IP["/iniciar-projeto — Escolhe ferramentas, cria AGENTS.md, fila e trava de senhas"]:::cmd
    IP --> CLR1(["Abre conversa nova (/clear)"]):::user
    CLR1 --> TR1["/triagem — Pergunta os 8 fatos sem código"]:::cmd
    TR1 --> DEC1(["Você decide o perfil (Enxuto, Padrão ou Completo)"]):::user
    DEC1 -. "Recusou gravar" .-> CHAT1["Só mostra resultado no chat"]:::check
    DEC1 -- "Aceitou gravar" --> ESC_V1["/escopo — Você conta telas, fluxos e funções da v1"]:::cmd
    ESC_V1 --> APR_V1(["Você aprova por escrito ('aprovo')"]):::user
    APR_V1 --> FILA(["Fila pronta (docs/fila.md)"]):::check

    %% Caminho B: Projeto existente
    BASE -- "Sim (já existe)" --> TR2["/triagem — Varre código só em leitura e mostra provas"]:::cmd
    TR2 --> DEC2(["Você decide o perfil"]):::user
    DEC2 --> CLR2(["Abre conversa nova (/clear)"]):::user
    CLR2 --> CONF1["/conformidade — Mede processo + amostra de código"]:::cmd
    CONF1 -. "Bloqueio imediato (ex.: senha no git)" .-> ALERTA["Avisa na hora sem esperar o fim"]:::warn
    ALERTA --> LAC
    CONF1 --> LAC{"Faltam itens ou há 'pendente de objeto'?"}:::user
    LAC -- "Não (tudo conforme)" --> FILA
    LAC -- "Sim" --> CLR3(["Abre conversa nova (/clear)"]):::user
    CLR3 --> ADOTAR["/adotar — Agrupa em até ~6 itens + item 'reavaliar'"]:::cmd
    ADOTAR -. "Recusou gravar" .-> CHAT2["Só mostra lista no chat"]:::check
    ADOTAR -- "Aceitou gravar" --> FILA

    classDef user fill:#FEF3C7,stroke:#D97706,color:#111827
    classDef cmd fill:#FFFFFF,stroke:#374151,color:#111827
    classDef check fill:#D1FAE5,stroke:#059669,color:#111827
    classDef warn fill:#FEE2E2,stroke:#DC2626,color:#111827
```

### 2. Da fila até a entrega e publicação (dia a dia)

```mermaid
flowchart LR
    FILA(["Fila (docs/fila.md)"]):::check --> PEGAR(["Você escolhe próximo item aberto ou pausado"]):::user

    PEGAR -. "Atalho: bug óbvio, texto ou estilo" .-> DISP["Marca escopado (dispensa)"]:::check
    DISP --> IMPL

    PEGAR -- "Funcionalidade, schema, login ou dinheiro" --> ESC["/escopo — Perguntas de decisão e provocações"]:::cmd
    ESC --> APR{"Você aprovou por escrito ('aprovo')?"}:::user
    APR -- "Não (pediu ajuste)" --> ESC
    APR -. "Descartou ideia" .-> DESC["Não grava / descarta"]:::check
    APR -- "Sim ('aprovo')" --> GRAVA_ESC["Grava escopo aprovado e marca escopado"]:::check
    GRAVA_ESC --> IMPL

    IMPL["Agente implementa (1 item andando por vez)"]:::cmd
    IMPL -. "Ideia nova não urgente" .-> FIM_FILA["Anota no fim da fila (aberto) e segue no atual"]:::check
    IMPL -. "Emergência (dado, dinheiro, vazamento, fora do ar)" .-> FURO["Fura a fila com sua autorização"]:::warn
    IMPL -. "Pausou sessão" .-> PAUSA["Marca pausado com onde parou e /clear"]:::check
    IMPL -- "Terminou e verificou" --> FEITO["Marca feito na fila"]:::check

    FEITO -- "Veio de lacuna da /adotar" --> CONF2["/conformidade — Confirma que fechou"]:::cmd
    CONF2 -- "Ainda falta (não fecha por autodeclaração)" --> VOLTA["Volta para fila / /adotar"]:::warn
    CONF2 -- "Tudo conforme" --> PUB

    FEITO -- "Item comum" --> PUB{"Mexeu em arquivo fora de docs/?"}:::user
    PUB -- "Sim" --> AV_PUB["Avisa 'pronto para publicar' (só publica com sua ordem)"]:::user
    PUB -- "Não" --> MAIS{"Tem mais itens na fila?"}:::user
    AV_PUB --> MAIS
    MAIS -- "Sim (/clear para nova sessão)" --> PEGAR
    MAIS -- "Não" --> FIM(["Ciclo encerrado"]):::check

    classDef user fill:#FEF3C7,stroke:#D97706,color:#111827
    classDef cmd fill:#FFFFFF,stroke:#374151,color:#111827
    classDef check fill:#D1FAE5,stroke:#059669,color:#111827
    classDef warn fill:#FEE2E2,stroke:#DC2626,color:#111827
```

**Legenda das cores:** **Amarelo** = decisão ou ação sua · **Branco** = comando ou execução do agente · **Verde** = registro gravado ou etapa concluída · **Vermelho** = alerta, bloqueio imediato, emergência ou pendência que impede fechar · **Seta tracejada** = atalho ou desvio no meio do caminho.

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
- **Olhe a última linha.** Cada comando termina dizendo a próxima tarefa e o modelo de IA indicado (**leve**, **intermediário** ou **mais capaz**). Se for diferente do que está em uso, troque antes de começar (no Claude Code, `/model`; nas outras ferramentas, o seletor de modelo).

---

*Conferido em 02/12/2026 com o pacote de comandos 0.6.0, tabela de perfis 0.9.0 e checklist de conformidade 0.7.0; em 04/12/2026 recebeu só a regra da última linha (pacote 0.8.0) e em 05/12/2026 o Caso D, do `/conectores` (pacote 0.9.0), e o Caso E, do `/tokens` (pacote 0.10.0, testado em dois projetos no Claude Code); no mesmo dia o Caso E passou a citar o Codex e o Antigravity (pacote 0.11.0, não testado nas duas). Se os comandos mudarem, este guia fica desatualizado até ser revisado.*
