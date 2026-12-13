# /tokens no OpenAI Codex

Parte lida só no Codex. Vale junto com o `SKILL.md`. Baseada na documentação oficial (`learn.chatgpt.com/docs/`), lida em 05/12/2026 em parte por resumo automático. Testada só no editor (VS Code): **se a tela mostrar outra coisa, vale a tela**, e diga isso no relatório.

## Como fazer cada coisa

**Qual é o formato:** o shell em que você roda comandos (PowerShell, Bash) **não diz o formato**: o editor e o programa também rodam comandos por ele. Afirme "terminal", "editor" ou "programa" só se o contexto da conversa disser. A chamada `$tokens` vale nos três: não serve para deduzir o formato. Sem certeza, escreva "formato: a conferir" e mostre as três colunas.

Mostre a coluna do formato em uso. Os comandos com `/` da coluna do terminal não valem no editor. Em **todo** texto, os comandos do framework levam `$`, nunca `/` (`$tokens peso`, `$conectores`).

| Ação | Terminal | Editor (VS Code) | Programa (app) |
|---|---|---|---|
| Chamar | `$tokens`, `$tokens cortar`, `$tokens peso` (ou `/skills`) | `$tokens`, `$tokens peso` (testado) | `$tokens` (a conferir) |
| Trocar de modelo | `/model` (mostra também o esforço, quando houver) | seletor abaixo da caixa de texto, com o nome e o esforço (visto na tela) | seletor de modelo (a conferir) |
| Conversa nova | `/new` ou `/clear` | botão de conversa nova (a conferir) | botão de conversa nova (a conferir) |
| Ver o consumo | `/status` (espaço restante); `/usage` (consumo da conta) | a conferir | `/status` (a conferir) |

## Quais modelos existem agora

**É o primeiro passo, antes de qualquer outra busca**, uma vez por conversa. Nunca escreva "nome não informado" sem ter rodado o comando. Ele mostra só nome e descrição; o arquivo é grande: **nunca o abra inteiro**. Com `CODEX_HOME` definido, use essa pasta.

- PowerShell: `(Get-Content -Raw -Encoding UTF8 "$HOME\.codex\models_cache.json" | ConvertFrom-Json).models | Where-Object visibility -eq 'list' | ForEach-Object { "$($_.display_name) | $($_.description)" }`
- Mac ou Linux: `python3 -c "import json,os;[print(m.get('display_name'),'|',m.get('description')) for m in json.load(open(os.path.expanduser('~/.codex/models_cache.json'),encoding='utf-8'))['models'] if m.get('visibility')=='list']"`

Esse arquivo não está na documentação: se não existir ou der erro, peça os nomes que aparecem no seletor (ou uma foto). **Nunca use nome de memória.**

**Decida você**, pelas descrições, e diga o escolhido: *mais capaz* é o descrito para trabalho complexo; *intermediário*, o equilibrado, de uso diário; *leve*, o rápido e barato. Prefira o que não for antigo (*legacy*). **Se não houver modelo do nível**, diga isso, indique o melhor da lista (com esforço alto no lugar do mais capaz, se o seletor oferecer) e avise que a análise de cortes fica menos confiável. Não chame um modelo leve de mais capaz.

**Fixe uma vez, no começo, o nome de cada nível** (mais capaz, intermediário, leve) e use em todas as linhas, no bloco final e na última: `intermediário (nome)`. Sem modelo do nível: `mais capaz (não há; use <melhor da lista>, esforço alto)`. **Nenhum nível aparece sem nome de modelo.** Rodada em modelo leve: a primeira frase do relatório diz "feita em modelo leve: confira cada achado antes de aplicar".

## Limites próprios

- **O Codex lê arquivos pelo terminal:** use só comandos de leitura (buscar texto, listar, contar caracteres). Nenhum comando que grave, instale ou acesse a rede.
- **Não abra** `config.toml` (do usuário ou do projeto), `~/.codex/auth.json` nem `.mcp.json`. Neles, só busca que devolve o nome do arquivo ou sim/não: `rg -l "<padrão>" <arquivo>`, `grep -lE "<padrão>" <arquivo>` ou PowerShell `Select-String -Quiet -Path "<arquivo>" -Pattern "<padrão>"`. No `auth.json`, nem busca. A única leitura de conteúdo em `models_cache.json` é a de "Quais modelos existem agora".
- Antes de ler `.codex/hooks.json`, busque nele, do mesmo jeito: `(?i)(bearer |api[_-]?key|password|secret|token)`. Achou: não abra; diga que não conferiu.
- **Não rode** `codex debug prompt-input` nem `codex mcp list`: a saída traz conteúdo e configuração.
- Ler fora do projeto (`~/.codex`, `~/.agents`) pode abrir janela de autorização: escreva antes, em português, **AÇÃO, MOTIVO, RISCO, CONSEQUÊNCIA, RECOMENDAÇÃO**.

## Medição

**Não há medição automática.** Estime pelos caracteres. O número da própria ferramenta é **opcional: nunca pare nem espere por ele**. Peça em linguagem simples, dizendo para que serve:

- **terminal:** "Opcional: digite `/status` e cole a resposta, para eu conferir o total.";
- **editor ou programa:** "Opcional: se a sua tela mostrar quanto da conversa já foi usado, mande uma foto para eu conferir o total. Se não mostrar, não precisa fazer nada."

O `/status` dá o total, **sem divisão por tipo**: não o distribua entre os achados.

Opcional, só no terminal e só se o usuário quiser rodar: `codex debug prompt-input | wc -m` (Bash) ou `((codex debug prompt-input) -join "").Length` (PowerShell) devolve **só um número**, os caracteres do que o modelo recebe, contando a marcação do formato. A documentação não diz se isso gasta uma chamada: avise antes. Peça só o número, nunca a saída.

## Como achar os arquivos

**Nunca liste nem busque o projeto inteiro** (`Get-ChildItem -Recurse`, `find .`, `grep -r .`): entra nas dependências e gasta dezenas de milhares de tokens. Ache tudo de uma vez, respeitando o `.gitignore`:

`git ls-files -co --exclude-standard -- ':(glob)**/AGENTS.md' ':(glob)**/AGENTS.override.md' '.agents' '.codex'`

Sem git: `rg --files --hidden -g '*AGENTS*.md' -g '!node_modules' -g '!.git'`. Corte toda saída (`| Select-Object -First 40` ou `| head -40`).

**O global faz parte do começo: confira, não pule.** Só nomes e tamanhos de `~/.codex/AGENTS*.md` e, das habilidades em `~/.agents/skills`, só a linha `description:` de cada `SKILL.md`. Se pedir autorização, escreva o aviso e peça; recusado, aí sim ponha em "não conferido".

## Tipo 1: o que carrega no começo

- **`AGENTS.md`:** o global (em `~/.codex`, ou na pasta de `CODEX_HOME`) e **um por pasta**, da raiz do projeto até a pasta atual. Em cada pasta, `AGENTS.override.md` substitui o `AGENTS.md` (aponte o que ficou ignorado por isso). Nomes alternativos podem ser definidos em `project_doc_fallback_filenames`.
- **Limite (instrução que não chega):** o Codex para de acrescentar arquivos quando a soma chega a `project_doc_max_bytes`, **32 KiB** por padrão. Some o tamanho **em bytes** dos arquivos dessa cadeia, na ordem; se passar, diga quais ficam de fora ou podem ser cortados. Se o arquivo global entra na soma: a conferir. O limite vale **só** para essa cadeia: nunca some habilidades nem outros documentos. Busque `project_doc_max_bytes|project_doc_fallback_filenames` nos `config.toml` só listando o arquivo: achou, o valor foi mudado lá e o usuário precisa conferir. Aumentar o limite faz gastar mais: não sugira como economia.
- **Habilidades:** nome, descrição e caminho de cada uma entram no começo, até cerca de 2% da janela do modelo. Pastas: `.agents/skills` (da pasta atual até a raiz do repositório) e `~/.agents/skills`. Aponte descrições longas das habilidades do usuário e do projeto.
- **Memórias:** vêm desligadas. Se existir `~/.codex/memories_v2` ou `~/.codex/memories`, diga o tamanho total (sem abrir) e que quanto dela entra no começo está **a conferir**.
- **Conectores (MCP):** busque `mcp_servers` nos `config.toml`, só listando o arquivo. Se todos os esquemas entram no começo, a documentação não diz: **a conferir**. Para ver quais são, o usuário pode rodar `codex mcp list`. Para desligar, indique o `$conectores`.

## Tipo 2

Procure também nas habilidades em `.agents/skills` do projeto.

## Tipo 3: o que entra sozinho no meio

- **`AGENTS.md` em subpastas abaixo da pasta atual:** a documentação não diz se o Codex os carrega depois. Liste os que existirem como **a conferir**, sem somar peso. Avise que quem abre o Codex dentro da subpasta carrega o de lá também.
- **Ganchos que acrescentam texto:** a saída de `SessionStart` (uma vez) e de `UserPromptSubmit` (**a cada pedido**) entra na conversa. Ficam em `.codex/hooks.json` ou em `[hooks]` no `config.toml` (busque `^\s*\[+hooks` só listando o arquivo). Só rodam depois que o usuário confia neles.

## Sinal de uso

A documentação não diz onde ficam os registros de conversa: escreva **"uso: a conferir"** e não procure.
