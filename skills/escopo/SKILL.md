---
name: escopo
description: Fecha o escopo com perguntas ANTES de implementar. Usar em ideia nova, mudança de comportamento, schema, dinheiro, privacidade ou autenticação, ao começar item da fila ou quando pedirem /escopo.
---

# Escopo antes de codar

> **Versão desta skill:** pacote de comandos 0.12.0 (v0, não calibrada).
> **Conforme a ferramenta (F-16):** este comando roda no Claude Code, no Google Antigravity e no OpenAI Codex. Para chamar: `/escopo` no Claude Code e no Antigravity; `$escopo` (ou pela lista `/skills`) no Codex. Onde o texto citar um recurso que a sua ferramenta não tem (modo de planejamento, janela de múltipla escolha, ferramenta com nome próprio), use o equivalente dela; se não houver, cumpra a regra com o que tiver (perguntas no chat, nenhuma edição antes da aprovação). O aviso de autorização em português vale em qualquer ferramenta: as janelas de confirmação de todas elas podem vir em inglês.

Objetivo: o usuário sair daqui com um escopo fechado e problemas antecipados, sem uma linha de código escrita.
Não implemente nada, não edite código. Só leia o que for preciso para fazer perguntas melhores (código vence documentação).

## Como conduzir

0. **Nenhuma edição durante o escopo.** Use o modo de planejamento, se a ferramenta tiver um que o agente ative sozinho (no Claude Code: `EnterPlanMode`, carregue o schema com `ToolSearch` se estiver adiado); ele bloqueia edição de arquivos e garante que nenhum código nasce durante o escopo. Se a ferramenta não tiver (Antigravity, Codex), **não edite nenhum arquivo** até a aprovação escrita: só leia e pergunte. Faça as perguntas no chat (ou na janela de múltipla escolha da ferramenta, como o `AskUserQuestion` do Claude Code, quando a decisão for de múltipla escolha). Ao final, mostre o escopo de uma página **no chat, em português**, e peça a aprovação escrita (regra "Aprovação do escopo", abaixo). A saída do modo de planejamento (no Claude Code, `ExitPlanMode`) só libera a gravação: **o clique na janela dela (em inglês) não aprova o escopo** (F-11). Só depois da aprovação escrita grave o doc.
1. **Releia a ideia** em uma frase e confirme se entendeu. Se o item já tem doc no projeto (ex.: `docs/` ou cronograma), leia só ele.
2. **Pergunte em blocos de 3 a 5**, nunca a lista toda de uma vez. Cada pergunta diz do que se trata, por que importa e o que acontece se não decidir (item 4 de "Como falar de códigos", pode ser numa frase só) e traz a **minha recomendação** (padrão) para o usuário poder responder só "ok" ou corrigir. Espere as respostas antes do próximo bloco. **Resposta que não decide não vira decisão** (F-11): "Other", "não sei", "preciso que você oriente" ou pedido de explicação levam a orientar, recomendar e **perguntar de novo**. O que ficar sem resposta vai para "Perguntas ainda abertas", nunca como decidido (nem com "decisão do usuário").
3. **Use o que o código já mostra** para tornar a pergunta concreta ("hoje X faz Y, e isso quebra se...") em vez de pergunta genérica.
4. **Pare de perguntar** quando as respostas deixarem de mudar a decisão. Não faça pergunta de enfeite.

## Como falar de códigos (F-13; vale no chat e nos arquivos gravados)

O usuário decide pelo que entende. Código solto (A-26, B-15, fato 7, R3) não ajuda ninguém a decidir.

1. **Nenhum código sozinho no chat.** Todo código vem com o nome curto entre parênteses: "A-08 (Segredos fora do repositório)", "fato 7 (Dado pessoal sensível)", "T4 (tema segredos)". Vale para itens A-xx, B-xx e I-xx, fatos, temas, achados, IDs da fila, riscos e regras. O nome sai do documento-fonte do framework (`profiles/CONFORMIDADE.md`, `profiles/PERFIS.md`, `core/CLASSIFICACAO-DE-RISCO.md`, `core/PRINCIPIOS.md`, a fila), **nunca de memória**, e é o **título** do código na fonte (ex.: o trecho em negrito da linha da tabela), **nunca um recorte da descrição** nem texto terminado em "…". Se a fonte não tiver título, resuma em até 8 palavras ou avise que falta o nome.
2. **Risco e regra não se confundem:** escreva sempre a palavra antes, "risco R3 (Auth, Dados Sensíveis, Pagamentos e Regras Críticas)" e "regra R03 (Evidência Obrigatória)".
3. **No resumo, o problema vem primeiro:** cada linha começa pelo que está errado e pelo efeito, e o código com nome vem depois, como referência para achar no relatório. Ex.: "Dá para tentar senhas sem limite no login, B-12 (Rate limiting em endpoints sensíveis): parcial."
4. **Toda pergunta de decisão** traz, antes da pergunta, três linhas: **Do que se trata** (em palavras simples), **Por que importa** e **Se não fizer nada** (o que acontece). Depois vem a pergunta, com a recomendação.
5. **Arquivo gravado** (relatório, registro, linha de fila) mantém os códigos e abre com **"Legenda dos códigos"**: só os códigos usados nele, mas **todos**: inclusive os citados dentro da evidência ou na nota da própria legenda e os do próprio projeto (regras, etapas, IDs da fila dele, com o nome tirado do documento do projeto), um por linha, com o nome curto da fonte. Uma faixa pode ir numa linha só (`regras R01–R12` — as 12 regras de conduta do framework; `ACH-01 a ACH-09` — achados deste relatório, título no quadro de achados). A nota de fontes diz que elas são **do FRAMEWORK-AGENTES-IA e não estão no projeto**, com a versão de cada documento (`core/` usa a do arquivo `VERSION` do framework). Código que não existe mais na fonte leva "(item retirado)".

## Eixos de pergunta (escolha os que mudam a decisão)

- **Problema:** qual dor real? Para quem? Com que frequência? Como a pessoa resolve hoje? O que acontece se não fizer nada?
- **Valor e custo:** quanto vale, quanto custa (horas, manutenção, tokens, dinheiro de terceiros)? Cabe agora ou vai para o fim da fila?
- **Fora de escopo:** o que NÃO entra nesta versão, de propósito?
- **Bordas:** zero itens, milhares de itens, dado antigo, dado duplicado, offline, falha no meio, duas pessoas ao mesmo tempo, fuso/virada de mês.
- **Dados e privacidade:** que dado novo nasce? Quem pode ver? LGPD? Vaza entre pessoas/casas? Dá para apagar?
- **Dinheiro e irreversibilidade:** algum cálculo muda saldo/valor? Dá para desfazer? Precisa de log/auditoria?
- **Impacto no existente:** que telas, tabelas, rotinas, testes e manuais mexem? Quebra dado já gravado? Precisa de migração?
- **Erro e recuperação:** como falha? O usuário percebe? Como volta ao normal?
- **Prova:** como saberemos que funcionou (critério de pronto verificável, não "ficou bom")? Como medir depois de publicar?
- **Dependências:** terceiros, prazo externo, outra sessão/branch reservando a mesma área?

## Provocações disruptivas (use pelo menos duas)

- **E se a premissa estiver errada?** Qual é o problema por trás do pedido? Existe forma de resolver sem a funcionalidade?
- **Versão de um dia:** qual seria a versão mais boba que já entrega 80% do valor? (planilha, atalho, texto fixo, configuração, processo manual)
- **Já existe?** O que no sistema ou no mercado já faz isso parcialmente? Dá para reaproveitar, comprar ou ligar em vez de construir?
- **Inverter:** e se fosse automático em vez de o usuário fazer? E se fosse o contrário (remover algo em vez de adicionar)?
- **Escalar:** e com 10x mais usuários/dados? E com 1 só usuário? Continua fazendo sentido?
- **Pré-mortem:** daqui a 3 meses isso foi um fracasso. Quais as 3 causas mais prováveis? Como evitar cada uma agora?
- **Custo de não decidir:** o que se perde esperando? E o que se perde se fizer errado e precisar desfazer?
- **Quem odiaria isso?** Que usuário, regra ou integração sai prejudicado?

## Saída: escopo fechado (uma página)

Quando o usuário aprovar, grave no doc do item (no projeto: o local que o CLAUDE.md/AGENTS.md dele indicar; sem indicação, `docs/escopo-<assunto>.md`):

```
# Escopo — <assunto>
Data: <dd/mm/aaaa> · Status: aprovado / rascunho
- Problema: <1–2 frases, para quem, por quê agora>
- Decisão: <o que será feito, na versão escolhida>
- Já existe (avaliado): <ferramentas/serviços que fazem parte disso, o que cobrem e a lacuna que sobra; ou "nada relevante">
- Alternativas descartadas: <e por quê>
- Fora de escopo: <lista>
- Regras e bordas decididas: <lista curta>
- Dados/privacidade: <o que nasce, quem vê>
- Riscos e plano B: <3 principais>
- Critério de pronto: <verificável>
- Etapas e modelo de IA recomendado: <leve | intermediário | mais capaz por etapa, se for grande (Haiku, Sonnet e Opus no Claude Code)>
- Perguntas ainda abertas: <ou "nenhuma">
```

## Regras

- **Sem aprovação explícita do usuário no escopo, não implemente.**
- **Aprovação do escopo (F-11).** Só vale aprovação **escrita pelo usuário no chat**, depois do resumo de uma página em português: "aprovo" ou outra frase inequívoca sobre o escopo inteiro ("aceito", "concordo com o escopo"). **Não aprovam:** o clique na janela do modo de planejamento ou em qualquer janela em inglês; "ok" dado a uma pergunta isolada; silêncio; resposta "Other" ou pedido de orientação. Aprovação parcial ("aprovo, menos X") aprova o resto, e X volta como pergunta.
- **`Status: aprovado` só com essa aprovação.** Nunca grave `Status: aprovado` nem marque `escopado` por conta própria; sem a aprovação escrita, o doc fica `Status: rascunho`.
- **Trava automática se respeita.** Se uma trava (permissão negada, gancho, classificador de segurança, janela de confirmação) barrar a gravação do escopo ou do status, **pare e avise o usuário em português**. Não grave o mesmo conteúdo por outro caminho (outra ferramenta ou outro comando). Vale em qualquer agente (Claude Code, Antigravity, Codex): **edite e crie arquivos só pela ferramenta de edição do agente**, nunca por script no terminal (`python`, `sed`, PowerShell, `cat >`), principalmente em `.claude/`, `.agents/` e `.codex/`. Build, testes e geradores do próprio projeto não entram nessa proibição.
- **Todo projeto tem fila** (padrão: `docs/fila.md`, ou a equivalente que o CLAUDE.md/AGENTS.md do projeto declarar). Ao gravar o escopo, marque o item `escopado` e rode o script da fila, se houver. Se a fila não tiver coluna de situação (painel, §0 de PENDENCIAS), o doc do escopo carrega `Status: aprovado` no cabeçalho, e a linha da fila cita o doc: **só implemento o que tem escopo `aprovado`**. Projeto sem fila: ofereça criá-la a partir do modelo antes de seguir.
- **Uma pasta só (F-34):** antes de gravar o doc e a fila, rode `git worktree list`; havendo mais de uma pasta de trabalho, pergunte em qual gravar (padrão: a pasta em que a conversa abriu), nunca grave na pasta do ramo `main` e não repita nas outras; siga o fluxo de ramos do projeto.
- Escopo aprovado não é eterno: se a implementação descobrir algo que o invalida, pare e volte ao usuário.
- Ideia nova puxada no meio de outro trabalho vai para o fim da fila (regra do projeto); só se escopa agora se o usuário pedir.
- Não escope bug óbvio, ajuste de texto ou estilo: avise que dispensa e siga.
- Antes da aprovação, termine propondo o próximo passo (aprovar por escrito, ajustar algum ponto ou descartar). **Depois de gravar o escopo aprovado**, termine com o bloco **"O que você pode fazer agora"** (adaptando `/` ou `$` conforme a ferramenta usada):
  - **Implementar o item agora** (se for pequeno/único e o usuário pedir) ou **abrir conversa nova (`/clear`) para implementar** com contexto limpo.
  - **Escopar o próximo item da fila** (se você estiver fechando vários itens antes de codar).
  - **Se este foi o escopo inicial das telas e funcionalidades:** revisar os itens criados na fila (`docs/fila.md`) e começar pelo primeiro com `/escopo` (se precisar detalhar) ou direto pela implementação.
- **Última linha (F-24):** toda resposta que encerra este comando, inclusive quando ele para antes do fim, termina, depois de tudo (até do bloco acima), com `Próxima tarefa: <descrição curta> — Modelo recomendado: <leve | intermediário | mais capaz> (<motivo curto>)`. **Mais capaz:** arquitetura, segurança, login, dinheiro, dado pessoal, banco de dados, produção ou erro que já resistiu a uma tentativa. **Intermediário:** o trabalho comum, inclusive `/iniciar-projeto`, `/adotar`, `/escopo`, `/conectores` e `/conformidade` nos perfis Padrão e Completo. **Leve:** leitura e checagem mecânica, como `/triagem` e `/conformidade` no perfil Enxuto. Neste comando a linha vale também na resposta que pede a aprovação (a próxima tarefa é a que vem depois do "aprovo"), não nos blocos de perguntas; use o modelo escrito em "Etapas e modelo de IA recomendado" do escopo.
