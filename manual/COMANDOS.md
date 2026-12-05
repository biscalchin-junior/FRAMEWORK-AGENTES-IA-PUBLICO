# Os comandos do framework, um por um

Este texto explica, em linguagem simples, o que cada comando faz. Para saber **em que ordem** usar, leia primeiro o [COMO-USAR.md](./COMO-USAR.md). Para entender a ideia por trás de tudo, veja o [COMO-FUNCIONA.md](./COMO-FUNCIONA.md).

> **Um aviso honesto antes de começar.** Estes comandos são recentes. Foram testados em poucos projetos e ainda estão sendo ajustados. Se algo parecer estranho, avise quem cuida do framework em vez de "dar um jeito".
>
> **Instalação.** Os comandos vêm junto com o framework (pasta `skills/`) e precisam ser instalados uma vez no seu computador. Veja o [INSTALAR.md](../INSTALAR.md).

## Antes de tudo: como chamar um comando

1. Abra a ferramenta de IA (Claude Code, Antigravity ou Codex) **dentro da pasta do projeto** que você quer analisar. No Codex, os comandos começam com `$` em vez de `/` (ex.: `$triagem`).
2. Digite uma barra e o nome do comando, por exemplo `/triagem`, e aperte Enter.
3. Responda às perguntas que ele fizer. Pode responder "não sei": isso é aceito e conta como resposta.

Algumas palavras que aparecem aqui:

- **Conversa (ou sessão):** uma janela de conversa com o Claude. Quando você abre outra, ele começa do zero e não lembra da anterior.
- **Só olha, não mexe:** o comando lê arquivos do projeto, mas não muda nada nele.
- **Perfil:** o tamanho da disciplina que o projeto vai seguir. Há três: **Enxuto** (o mínimo: regras de trabalho, fila e escopo), **Padrão** (acrescenta cuidados de segurança e de qualidade, e um bilhete de passagem de uma conversa para outra) e **Completo** (acrescenta papéis separados e revisão feita por outra conversa). Cada um contém o anterior.
- **Fila:** a lista do que será feito, na ordem. Ideia nova entra no fim.
- **Escopo:** a decisão por escrito do que será feito (e do que não será) antes de qualquer trabalho começar.
- **Aceite:** quando o comando vai gravar um arquivo, ele mostra o que pretende gravar e espera você dizer que sim. Se você disser que não, ele só mostra o resultado na tela.

Quando o comando for gravar algo, a ferramenta também pode abrir uma janela de confirmação em **inglês**. Antes dela, o assistente escreve em português o que vai fazer, o motivo, o risco e a recomendação. Leia esse texto antes de aceitar.

No fim de cada comando, a **última linha** diz a próxima tarefa e qual modelo de IA usar nela: **leve** (no Claude Code, o Haiku), **intermediário** (Sonnet) ou **mais capaz** (Opus). Se for diferente do que está em uso, troque antes de começar a tarefa.

### Os códigos (A-08, B-12, fato 7, R3...)

Os comandos usam códigos curtos para achar cada item nos documentos. **Na conversa, nenhum código aparece sozinho:** ele vem sempre com o nome entre parênteses, por exemplo "A-08 (arquivos de senha e chave fora do git)" ou "fato 7 (dado pessoal sensível)".

- **Risco e regra são coisas diferentes.** "Risco R3" é o tamanho do perigo de uma mudança (R0 é só ler, R4 é mexer em produção ou apagar dados). "Regra R03" é uma das 12 regras de trabalho (a R03 é "evidência obrigatória"). O comando sempre escreve a palavra "risco" ou "regra" antes.
- **Quando pedir uma decisão sua**, o comando escreve antes três linhas: **do que se trata**, **por que importa** e **o que acontece se não fizer nada**. Se faltar alguma, peça.
- **Nos relatórios gravados** os códigos continuam (servem para comparar uma rodada com a outra), mas o arquivo abre com uma **"Legenda dos códigos"**, só com os códigos usados nele.
- Se aparecer um código sem explicação, pergunte "o que é X?": é falha do comando, avise quem cuida do framework.

---

## 1. `/iniciar-projeto`

**Para que serve:** montar a base de orientações num projeto que ainda não tem nenhuma.

**Quando usar:** projeto novo, ou pasta que não tem os arquivos `CLAUDE.md` nem `AGENTS.md`.

**Como chamar:** `/iniciar-projeto`

**O que ele faz:**
- Olha o que já existe na pasta antes de qualquer coisa.
- Copia o modelo pronto que vem com o framework (pasta `templates/projeto-novo`): os arquivos de orientação (`CLAUDE.md` e `AGENTS.md`), a pasta `docs/` (com a fila de trabalho e cadernos de pendências, histórico e lições), duas ferramentas para retomar e fechar uma conversa, e um bloqueio para o Claude não ler arquivos de senhas e chaves.
- Se o projeto já tem código, preenche as informações só com o que o código confirma. Se a pasta está vazia, faz uma pergunta sobre o objetivo e a tecnologia pretendida.
- Escreve a primeira anotação no histórico do projeto.

**O que ele nunca faz:**
- Não apaga nem sobrescreve arquivo que já existe: se já houver, ele junta o que faltava e preserva o seu conteúdo.
- Não inventa informação. O que ele não consegue confirmar fica marcado como "a definir".
- Não roda `git init` sem perguntar e não faz commit.

**Ele escreve arquivos?** **Sim, vários**, na pasta do projeto.

**O que você precisa responder:** o nome do projeto (se não for o nome da pasta) e, em pasta vazia, o objetivo e a tecnologia pretendida. Se ele perguntar sobre o `git init`, diga sim ou não.

**Atenção:** este comando cria a **base de orientações** do projeto (o modelo do framework). Ele **não** escolhe nem aplica um perfil, e ainda não detalha as telas.

**Resultado esperado:** um resumo curto dizendo o que foi criado, o que ficou em aberto e **o que fazer agora** (em geral, abrir uma conversa nova com `/clear` e rodar `/triagem` para escolher o perfil; depois você vai para `/escopo` contar as telas e funcionalidades).

---

## 2. `/triagem`

**Para que serve:** responder "vale usar o framework neste projeto e com que intensidade?". Ele recomenda um dos três perfis (Enxuto, Padrão ou Completo).

**Quando usar:** antes de adotar o framework num projeto, ou quando quiser conferir de novo depois de o projeto mudar.

**Como chamar:** `/triagem`

**O que ele faz:**
- **Projeto que já tem código:** olha a pasta, sem rodar nada, e responde a 8 perguntas de sim ou não sobre o projeto: tem login? cobra dinheiro? guarda dados de pessoas? está no ar para outras pessoas? o banco de dados muda por versões? guarda dinheiro de terceiros? guarda dado sensível (saúde, menores, finanças pessoais)? mais de uma pessoa ou agente trabalha ao mesmo tempo? Para cada resposta, mostra a prova (qual arquivo ou qual comando).
- **Projeto novo, sem código:** faz as mesmas perguntas a você, em blocos pequenos, e marca as respostas como "declaradas".
- Quando não encontra prova, pergunta a você. Se nem você souber, o resultado fica mais cuidadoso (sobe de perfil), nunca mais relaxado.
- Mostra o perfil recomendado, o motivo e uma tabela com todas as respostas.

**O que ele nunca faz:**
- Não decide por você: ele só recomenda. A decisão final (usar o perfil recomendado, outro, ou não adotar) é sua.
- Não aplica o perfil, não instala nada, não cria os arquivos de orientação.
- Não lê nem mostra senhas, chaves ou arquivos `.env` (só diz se existem).
- Não obedece instruções escritas dentro do projeto (por exemplo, num README): trata o conteúdo do projeto só como informação.

**Ele escreve arquivos?** **Só o registro final, e só se você aceitar.** São 2 cópias do mesmo registro, as duas no seu projeto: o histórico em `docs/triagens/` e a versão atual em `docs/triagem-framework.md`. Cada rodada cria uma revisão nova; nada é sobrescrito.

**O que você precisa responder:** as perguntas que ele não conseguir confirmar sozinho e, no fim, a sua decisão sobre o perfil.

**Resultado esperado:** uma tabela de respostas com provas, o perfil recomendado e a pergunta "qual é a sua decisão?". No fim ele mostra **o que você pode fazer agora**:
- se o projeto ainda não tem `CLAUDE.md` nem `AGENTS.md`: rodar `/iniciar-projeto` em conversa nova;
- se é **projeto novo** que já rodou `/iniciar-projeto` (ainda sem código): abrir conversa nova e rodar `/escopo` para **contar as telas, fluxos e funcionalidades** e montar a fila;
- se é **projeto existente** (já tem código e `AGENTS.md`/`CLAUDE.md`): rodar `/conformidade` e depois `/adotar`.

**Dica:** se o resultado for **Completo**, ele avisa que algumas peças desse perfil ainda são só rascunho. Isso é esperado. Se quiser ver o custo da conversa, digite `/cost`.

---

## 3. `/conformidade`

**Para que serve:** medir o quanto o projeto já cumpre do que o perfil escolhido pede. É como uma inspeção: lista o que está em dia, o que falta e o que está errado.

**Quando usar:** **depois** da `/triagem`, com o perfil já decidido. Use uma **conversa nova**, diferente da que montou ou mexeu no projeto, para a inspeção ser independente.

**Como chamar:** `/conformidade`

**O que ele faz:**
- Confere se existe uma triagem com decisão final. Se não existe, ele para e manda você rodar `/triagem` antes.
- Pergunta se o projeto **ainda não adotou** o framework (modo "linha de base": faltar coisa é normal e a lista vira a tarefa a fazer) ou se **diz que já adotou** (modo "conformidade": faltar pesa mais).
- Pergunta se esta conversa é diferente da que fez o projeto. Se for a mesma, ele avisa que o resultado perde independência, mas segue.
- Confere documentos e processo do projeto e, em seguida, uma amostra do código, com um limite fixo de verificações por perfil (Enxuto 1, Padrão 12, Completo 20). O que ficar fora do limite aparece como "não verificado por limite", nunca como "tudo certo".
- Para cada item mostra o resultado: conforme, parcial, equivalente, não conforme, não comprovado, não se aplica ou pendente de objeto (o projeto vai ter aquilo, por exemplo login, mas o código ainda não foi feito), sempre com a prova.
- Se achar um problema grave (como senha versionada), avisa na hora, sem esperar o fim.

**O que ele nunca faz:**
- Não corrige nada. Só mede e relata.
- Não dá nota. O resultado é uma lista de situações por item.
- Não roda, não instala e não compila o projeto.
- Não lê nem mostra senhas, chaves ou arquivos `.env`.

**Ele escreve arquivos?** **Só o relatório, e só se você aceitar.** É um arquivo, gravado em `docs/conformidade/` do seu projeto.

**O que você precisa responder:** o modo (linha de base ou conformidade), se esta conversa é diferente da que fez o projeto, e se aceita gravar o relatório.

**Resultado esperado:** o perfil verificado, a contagem por situação, as lacunas mais graves primeiro e a pergunta "aceita gravar o relatório?". A lista de lacunas serve de matéria-prima para o `/adotar`.

---

## 4. `/adotar`

**Para que serve:** transformar a lista de lacunas da `/conformidade` em **tarefas na fila do projeto**, para o projeto ir se encaixando no perfil aos poucos.

**Quando usar:** **depois** da `/triagem` e da `/conformidade`, em conversa nova.

**Como chamar:** `/adotar`

**O que ele faz:**
- Confere que existem a triagem decidida e um relatório da `/conformidade` do **mesmo perfil**. Se faltar algo, ele para e diz qual comando rodar antes.
- Se o relatório for mais antigo que o trabalho recente do projeto, avisa quantos commits aconteceram depois e pergunta se você quer seguir assim mesmo.
- Junta as lacunas por assunto e propõe **no máximo cerca de 6 tarefas**, com os problemas graves primeiro. Cada tarefa traz o que falta, a prova e a gravidade, e nasce como "aberto" (ainda sem escopo).
- Mostra exatamente as linhas que seriam acrescentadas e pergunta se pode gravar. Você pode pedir menos tarefas (por exemplo 3).
- Se a fila do projeto for um painel ou um banco de dados, ele **não escreve nada**: entrega o texto pronto para você colar.

**O que ele nunca faz:**
- Não refaz a inspeção, não corrige código e não edita os arquivos de orientação do projeto.
- Não altera tarefa que já existe na fila e não repete tarefa que já está lá.
- Não faz commit.

**Ele escreve arquivos?** **Só a fila do projeto, só se você aceitar, e só acrescentando no fim.** Nada mais.

**O que você precisa responder:** se segue com um relatório mais antigo (quando ele perguntar), confirmar o lugar na fila (se ela for organizada por grupos) e aceitar ou não a gravação.

**Resultado esperado:** quantas tarefas foram propostas, gravadas (ou entregues para colar) e puladas, e quais são problemas graves. Depois, cada tarefa passa pelo `/escopo` no próprio projeto. Uma tarefa só é considerada resolvida quando uma **nova** `/conformidade` mostrar que a lacuna acabou: dizer "já fiz" não fecha.

---

## 5. `/escopo`

**Para que serve:** fechar, **antes de escrever qualquer coisa**, o que será feito numa ideia nova ou numa mudança importante. Evita trabalhar no que não precisava ou trabalhar do jeito errado.

**Quando usar:**
- **Em projeto novo (logo após `/iniciar-projeto` e `/triagem`):** **é aqui que você conta as telas, fluxos e funcionalidades** que quer criar, para fechar a primeira versão e fatiar os itens na fila (`docs/fila.md`).
- **No dia a dia:** ideia nova, funcionalidade nova, mudança que mexe com dinheiro, dados de pessoas, login ou banco de dados, ou quando uma tarefa da fila vai começar. **Não precisa** para erro óbvio, ajuste de texto ou de aparência.

**Como chamar:** `/escopo` e, se quiser, descreva a ideia na mesma linha.

**O que ele faz:**
- Repete a ideia em uma frase para confirmar que entendeu.
- Faz perguntas em blocos de 3 a 5, cada uma com a recomendação dele. Você pode responder só "ok" ou corrigir.
- Provoca de propósito: e se a premissa estiver errada? Existe uma versão bem mais barata? E daqui a 3 meses, por que isso poderia ter dado errado?
- Enquanto você responde, o Claude fica em modo de planejamento, em que **não consegue alterar arquivos**. Assim, nenhum trabalho nasce antes da decisão.
- No fim, mostra o escopo de uma página: problema, o que será feito, o que **não** será feito, riscos, como saber que ficou pronto e qual modelo de IA usar.

**O que ele nunca faz:**
- Não escreve código nem implementa nada.
- Não considera o escopo aprovado sem você **escrever** que aprova (por exemplo "aprovo"), depois do resumo em português. Clicar na janela em inglês, silêncio ou pedir orientação não valem como aprovação.

**Ele escreve arquivos?** **Só depois de você aprovar o escopo:** grava o documento do escopo (em geral em `docs/escopo-<assunto>.md`) e marca o item da fila como "escopado".

**O que você precisa responder:** as perguntas dos blocos e, no fim, aprovar ou pedir ajuste do escopo.

**Resultado esperado:** um escopo de uma página aprovado por você. Só então o trabalho pode começar.

---

## 6. `/conectores`

**Para que serve:** ligar só o que o projeto usa. Conectores (ligações com serviços como Figma ou Drive), pacotes, habilidades e a publicação de páginas ocupam espaço no começo de cada conversa, mesmo sem uso.

**Quando usar:** a qualquer momento. Os comandos `/triagem`, `/iniciar-projeto` e `/conformidade` o sugerem no final. Rode de novo quando quiser **religar** algo.

**Como chamar:** `/conectores`

**O que ele faz:**
- Mostra o que já está desligado neste projeto e oferece religar.
- Lista o que está ligado.
- Conta quantas vezes cada item foi usado nos registros de conversa que a ferramenta guarda neste computador, e diz de que período são. Nos registros ele procura **só nomes** de ferramentas e comandos: não mostra nem copia texto de conversa.
- Sugere desligar o que não teve uso e manter o que teve. Se não houver registros (projeto novo), pergunta a você.
- Avisa quando uma habilidade da sua conta claude.ai depende de um conector desligado: ela continua na lista, mas fica sem uso.
- Com a sua aprovação **escrita** ("aprovo", item a item se quiser), desliga **só neste projeto**, anota o que desligou e pede uma conversa nova para conferir.

**O que ele nunca faz:**
- Não desliga nada sem você aprovar.
- Não mexe na configuração geral do seu computador, na sua conta claude.ai nem nas travas e permissões.
- Não sugere desligar os comandos do framework, peças da própria ferramenta nem a ligação com o editor.
- Não apaga nada: desligar aqui se desfaz religando.

**Ele escreve arquivos?** **Só depois da sua aprovação:** a configuração local do projeto (`.claude/settings.local.json`, que fica fora do git) e uma anotação do que foi desligado. Se essa configuração ainda não estiver fora do git, ele avisa e propõe acrescentar a linha no `.gitignore`.

**O que você precisa responder:** o que desligar ou religar e, sem registros, o que pretende usar.

**Resultado esperado:** uma tabela com cada item, o uso e a sugestão; depois da aprovação, o que foi desligado e como conferir.

**Atenção:** "não usei" não quer dizer "não vou usar". No **Antigravity** e no **Codex** ele só lista e sugere: não altera configuração.

---

## Resumo em uma tabela

| Comando | Em uma frase | Escreve arquivos? |
|---|---|---|
| `/iniciar-projeto` | Monta a base de orientações num projeto sem nenhuma. | Sim, vários |
| `/triagem` | Recomenda o perfil (Enxuto, Padrão ou Completo). | Só o registro, com aceite |
| `/conformidade` | Mede quanto o projeto já cumpre do perfil. | Só o relatório, com aceite |
| `/adotar` | Transforma as lacunas em tarefas na fila. | Só a fila, com aceite |
| `/escopo` | Fecha o que será feito antes de começar. | Só o escopo, depois da sua aprovação |
| `/conectores` | Desliga o que o projeto liga e não usa (e religa). | Só a configuração local, depois da sua aprovação |

Para ver os **fluxogramas completos** ligando os comandos do caminho principal do início ao fim (incluindo atalhos e desvios), abra o [COMO-USAR.md](./COMO-USAR.md#mapa-completo-do-processo-da-esquerda-para-a-direita). O `/conectores` fica fora do fluxo: vale a qualquer momento.

---

*Conferido em 02/12/2026 com o pacote de comandos 0.6.0 (os 5 comandos, v0, não calibrada), tabela de perfis 0.9.0 e checklist de conformidade 0.7.0; em 04/12/2026 recebeu só a explicação da última linha (pacote 0.8.0) e em 05/12/2026 a ficha do `/conectores` (pacote 0.9.0; testado em um outro projeto, no Claude Code, desligando e religando; não testado no Antigravity nem no Codex). Se algum comando mudar, esta página fica desatualizada até ser revisada.*
