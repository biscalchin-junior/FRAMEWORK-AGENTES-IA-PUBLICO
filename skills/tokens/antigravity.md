# /tokens no Google Antigravity

Parte lida só no Antigravity. Vale junto com o `SKILL.md`. Baseada na documentação oficial (`antigravity.google/docs/`), lida em 05/12/2026. **Ainda não testada no Antigravity:** se a tela mostrar outra coisa, vale a tela, e diga isso no relatório.

## Como fazer cada coisa

Mostre a coluna do formato em uso. **Só afirme o formato se a conversa disser com clareza**: o mesmo agente roda no terminal, no programa, no editor e dentro do VS Code. Sem certeza, escreva "formato: a conferir" e mostre todas.

| Ação | Terminal (CLI) | Programa (app) | Editor (IDE) e extensão do VS Code |
|---|---|---|---|
| Chamar | `/tokens`, `/tokens cortar`, `/tokens peso` | `/tokens` na caixa de mensagem | `/tokens` (a conferir) |
| Trocar de modelo | `/model` (abre a escolha) | seletor de modelo abaixo da caixa de texto | a conferir |
| Conversa nova | `/clear` (ou `/new`) | botão *New Conversation* (a conferir) | a conferir |
| Ver o consumo | `/context` (por tipo) | *Settings > Projects > (o projeto) > Customizations* (só as personalizações); *View Usage* no menu de modelos | a conferir |

## Quais modelos existem agora

**É o primeiro passo**, uma vez por conversa: rode `agy models` (a conferir: não está na documentação oficial lida). Se o comando não existir, falhar, pedir login ou demorar, **não insista**: peça os nomes que aparecem no seletor (ou uma foto). **Nunca use nome de memória.**

**Decida você** e diga o escolhido: *mais capaz* é o indicado para trabalho complexo; *intermediário*, o de uso diário; *leve*, o rápido e barato. **Se não houver modelo do nível**, diga isso, indique o melhor da lista e avise o que se perde. Só pelo nome não der para saber o nível: escreva "a conferir".

**Fixe uma vez, no começo, o nome de cada nível** (mais capaz, intermediário, leve) e use em todas as linhas, no bloco final e na última: `intermediário (nome)`. Sem modelo do nível: `mais capaz (não há; use <melhor da lista>)`. **Nenhum nível aparece sem nome de modelo.** Rodada em modelo leve: a primeira frase do relatório diz "feita em modelo leve: confira cada achado antes de aplicar".

## Limites próprios

- **Procure e leia com as ferramentas de busca e de leitura**; o terminal serve só para listar, contar caracteres e para o `agy models`.
- **Não abra** `mcp_config.json`, arquivos de login nem a configuração geral do usuário. Em `mcp_config.json`, só busca que devolve o nome do arquivo.
- Antes de ler `.agents/hooks.json`, busque nele, do mesmo jeito: `(?i)(bearer |api[_-]?key|password|secret|token)`. Achou: não abra; diga que não conferiu.
- Ler fora do projeto (`~/.gemini`) pode abrir janela de autorização: escreva antes, em português, **AÇÃO, MOTIVO, RISCO, CONSEQUÊNCIA, RECOMENDAÇÃO**.

## Medição

**Não há medição automática.** Estime pelos caracteres. O número da própria ferramenta é **opcional: nunca pare nem espere por ele**. Peça em linguagem simples, dizendo que é opcional, que serve para conferir o total e que, se a pessoa não achar, não precisa fazer nada:

- **terminal:** digitar `/context` e colar a resposta (ou mandar foto). Ela divide o consumo por tipo;
- **programa:** foto de *Settings > Projects > (o projeto) > Customizations*. Mostra o peso das personalizações, não o da conversa inteira;
- **editor ou extensão:** foto de qualquer tela que mostre o consumo, se houver.

Com número por categoria, use-o e marque o resto como estimativa.

## Tipo 1: o que carrega no começo

- **Instruções:** `AGENTS.md` e `GEMINI.md` da pasta aberta até a raiz do repositório (fora de um repositório, só a pasta aberta).
- **Globais do usuário:** `~/.gemini/AGENTS.md`, `~/.gemini/GEMINI.md`, `~/.gemini/config/AGENTS.md`, `~/.gemini/config/GEMINI.md` e `~/.gemini/config/rules/*.md`. Diga o tamanho dos que existirem.
- **Regras em `.agents/rules/*.md`**, pelo campo `trigger` do cabeçalho:
  - `always_on`: o texto inteiro entra **a cada rodada**;
  - `model_decision`: entram só o caminho e a `description` (obrigatória);
  - `glob`: a regra entra quando o agente mexe em arquivo que casa com `globs`;
  - `manual`: só quando o usuário a cita com `@` (o terminal não permite citar).

  Para seção ou regra de assunto ocasional, sugira `model_decision` ou `glob`. Nunca para regra protegida.
- **Arquivos embutidos com `@rótulo`:** entram junto, inteiros. O `@arquivo` simples não embute.
- **Instrução que não chega.** Confira e avise:
  - habilidade com **cabeçalho quebrado** (busca do `SKILL.md`): **não carrega** (visto no programa, que avisa "A customization failed to load");
  - regra em `.agents/rules` **sem `trigger` ou com valor inválido** (ex.: `alwaysOn`): é descartada sem aviso;
  - arquivo de regra, **inclusive `AGENTS.md` e `GEMINI.md`**, acima de **24.000 bytes** (contando o que ele embute): é cortado;
  - regras globais e `always_on` somando mais de **20.000 tokens** (estimativa): as maiores viram só um ponteiro com caminho e descrição;
  - `AGENTS.md` ou `GEMINI.md` em **subpasta abaixo** da pasta aberta: **não é carregado**, nem quando o agente mexe ali. Não pesa; liste só os que parecem instrução que o usuário espera que valha.
- **Habilidades:** nome e descrição entram **a cada rodada**. Pastas: `.agents/skills` e `~/.gemini/config/skills` (no terminal, também `~/.gemini/skills` e `~/.gemini/antigravity-cli/skills`). Aponte descrições longas das habilidades do usuário e do projeto.
- **Conectores (MCP):** por padrão carregam sob demanda. Busque `"eager"\s*:\s*true` nos `mcp_config.json`, só listando o arquivo: achou, há ferramenta carregada inteira desde o começo; indique o `/conectores`.
- **Memória:** a documentação não descreve: **a conferir**.

## Tipo 2

Procure também em `.agents/rules` e nas habilidades em `.agents/skills` do projeto.

## Tipo 3: o que entra sozinho no meio

- **Regras `glob`** (acima): entram conforme os arquivos tocados. Aponte as grandes com padrão amplo demais (ex.: `**/*`).
- **Ganchos que acrescentam texto** (`.agents/hooks.json`; o global não é aberto): `SessionStart` (uma vez), `PreInvocation` e `PostInvocation` (**a cada chamada do modelo**, e o texto fica na conversa), e `Stop` quando manda continuar.

## Sinal de uso

Os registros ficam em `<pasta de dados>/brain/<conversa>/.system_generated/logs/transcript.jsonl`; a pasta de dados é `~/.gemini/antigravity` (programa), `~/.gemini/antigravity-cli` (terminal) ou `~/.gemini/antigravity-ide` (editor). Eles misturam todos os projetos e o formato não é documentado. Por isso, **só conte arquivos de registro** que contenham o caminho completo do arquivo procurado (busca que só lista o arquivo ou conta; **nunca mostre a linha**). Isso é **indício**, não prova de leitura (o nome pode só ter sido citado): escreva "a conferir". Se não der para buscar sem mostrar texto, não busque.
