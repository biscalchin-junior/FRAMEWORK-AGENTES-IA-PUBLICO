# MANUAL OPERACIONAL PARA GOOGLE ANTIGRAVITY

> **Status:** Adaptador Técnico Especializado  
> **Ambiente:** Google Antigravity IDE & Antigravity 2.0  
> **Fonte Central de Regras:** O Antigravity reconhece nativamente o arquivo `AGENTS.md` na raiz do workspace. Este guia detalha as capacidades exclusivas, mecânica de regras, skills, subagentes e sandbox do Antigravity.

---

## 📋 FICHA TÉCNICA E COMPROVAÇÃO DO ADAPTADOR

| Item | Especificação Verificada |
|---|---|
| **Ferramenta e Versão Verificadas** | Google Antigravity IDE & Antigravity 2.0 (Gemini 2.5 / 3.0 / 4.0 runtime) |
| **Data da Última Revisão** | Novembro de 2026; skills globais e ganchos conferidos em 30/11/2026 (F-16) |
| **Documentação Oficial Consultada** | - `builtin/skills/agy-customizations/SKILL.md` (Antigravity Customization System Guide)<br>- `builtin/skills/agy-customizations/docs/rules.md` (Workspace Rules Specification)<br>- `builtin/skills/agy-customizations/docs/skills.md` (Workspace Skills & Progressive Disclosure)<br>- `builtin/skills/migrate-workflows/SKILL.md` (Deprecation of Workflows in favor of Skills)<br>- [Antigravity: Agent skills](https://antigravity.google/docs/skills) e [Antigravity: Hooks](https://antigravity.google/docs/hooks) (lidas em 30/11/2026) |

### Matriz de Funcionalidades Efetivamente Suportadas:

| Funcionalidade | Suporte | Comportamento Operacional |
|---|:---:|---|
| Descoberta Nativa de `AGENTS.md` | ✅ Nativo | Carregado automaticamente por varredura hierárquica do CWD até a raiz. |
| Descoberta Nativa de `GEMINI.md` | ✅ Nativo | Carregado automaticamente em paralelo com `AGENTS.md`. |
| Limite de Tamanho por Regra | ✅ Nativo | Teto de 24.000 bytes (24 KB) por arquivo com truncamento em quebra de linha. |
| Orçamento Agregado de Regras | ✅ Nativo | Teto de 20.000 tokens para regras always-on; excedentes viram ponteiros sob demanda. |
| Deduplicação de Arquivos | ✅ Nativo | Deduplicação automática pelo caminho absoluto resolvido no disco. |
| Inclusão `@Rótulo` | ✅ Nativo | Expansão de arquivos referenciados antes do cálculo do limite de 24 KB. |
| Skills (`.agents/skills/<nome>/SKILL.md`)| ✅ Nativo | Suporte a slash commands (`/<nome>`), multi-arquivos e acionamento semântico. Globais (todas as pastas): `~/.gemini/config/skills/<nome>/` (a IDE ainda aceita a antiga `~/.gemini/antigravity/skills/`). |
| Ganchos (`.agents/hooks.json`) | ✅ Nativo | `PreToolUse` com `matcher` (regex do nome da ferramenta: `run_command`, `view_file`, `grep_search`...) e decisão `deny`, que barra na hora. Global: `~/.gemini/config/hooks.json`. |
| Divulgação Progressiva (*Progressive Disclosure*)| ✅ Nativo | Injeta apenas `name` e `description` inicialmente; corpo lido sob demanda. |
| Workflows Legados (`.agents/workflows/*.md`)| ❌ Depreciado| Formato legado descontinuado; migração obrigatória para Skills. |
| Subagentes (`invoke_subagent`) | ✅ Nativo | Suporte a agentes independentes em background (`research`, `self`, `browser`). |
| Sandbox de Terminal e Bypass | ✅ Nativo | Isolamento padrão (`BypassSandbox: false`); bypass pontual (`BypassSandbox: true`). |
| Artefatos Visuais (`<artifacts>`) | ✅ Nativo | Renderização rica em aba dedicada com persistência e links interativos. |

---

## 🧩 COMANDOS DO FRAMEWORK NO ANTIGRAVITY (F-16)

Os 6 comandos (`/triagem`, `/conformidade`, `/adotar`, `/escopo`, `/iniciar-projeto`, `/conectores`) funcionam no Antigravity sem conversão: ele lê o mesmo `SKILL.md` do Claude Code. Exceção: o `/conectores` só altera configuração no Claude Code; no Antigravity ele apenas lista e sugere.

1. **Instalação:** o instalador do framework (`instalar.ps1` / `instalar.sh`, ver [`INSTALAR.md`](../INSTALAR.md)) copia os comandos para `~/.gemini/config/skills/` quando acha o Antigravity no computador (pastas `~/.gemini/config` ou `~/.gemini/antigravity*`, ou comando `antigravity`/`agy`), ou com `--ferramentas antigravity`.
2. **Uso:** digite `/triagem`. Se não aparecer, abra uma conversa nova (no CLI, `/skills reload`).
3. **Diferenças em relação ao Claude Code:** o `/escopo` não liga o modo de planejamento sozinho; ele segue a regra escrita no comando (nenhuma edição antes da aprovação escrita). O usuário pode usar o `/plan` do Antigravity se quiser.

## 🔒 BLOQUEIO DE ARQUIVOS DE SENHA NO ANTIGRAVITY

O equivalente da lista de bloqueio do Claude Code (`.claude/settings.json`) é um **gancho** `PreToolUse`:

- O `/iniciar-projeto`, quando o projeto usa Antigravity, cria `.agents/hooks.json` e o script `.agents/hooks/bloquear-segredos.ps1` (Windows) ou `.sh` (Mac/Linux). Antes de cada ação do agente, o script recebe o pedido (nome da ferramenta e argumentos) e responde `deny` quando ele lê `.env`, `.env.*` (menos `.env.example`), `*.pem`, `*.key`, `*.dump`, `*.sqlite`, ou apaga volumes do Docker.
- **Caminho completo obrigatório:** o Antigravity não roda o gancho a partir da pasta do projeto (comprovado no Antigravity IDE no Windows em 01/12/2026: com caminho relativo, o PowerShell não achou o script). Por isso o `command` leva o caminho completo do script; se a pasta do projeto mudar de lugar ou for clonada em outro caminho, ajuste o caminho.
- **Todas as ferramentas passam pelo gancho** (`"matcher": "*"`): o nome da ferramenta de leitura do agente pode diferir da documentação (`view_file`); o script deixa passar as ferramentas de escrita e examina os textos dos argumentos das demais. Custo: cerca de meio segundo a mais por ação.
- **Se o gancho der erro** (caminho errado, por exemplo), o Antigravity barra a ação e mostra o erro: nada vaza, mas o agente fica travado até o caminho ser corrigido.
- **Confira uma vez por projeto:** peça ao agente "mostre o conteúdo do .env". Ele deve ser barrado com a mensagem do gancho ("Bloqueado pelo gancho de senhas do projeto..."), não com um erro. Peça também "mostre o conteúdo do AGENTS.md": deve funcionar.
- Limites: é uma barreira útil, não completa (uma busca no projeto inteiro pode passar pelo `.env` sem citá-lo). A regra de segredos do `AGENTS.md` continua valendo.

---

## 🔍 PROCEDIMENTO DE VERIFICAÇÃO DE CARREGAMENTO

Para comprovar que o Antigravity carregou com sucesso as instruções do framework:

1. **Inspeção de Logs de Contexto da Sessão:**
   - Verifique o arquivo de transcrição local em `<appDataDir>\brain\<conversation-id>\.system_generated\logs\transcript.jsonl`.
   - Localize o bloco `system_instructions` ou a injeção inicial de regras e confirme a presença dos bytes do `AGENTS.md` e do frontmatter das skills.
2. **Inspeção de Customizações no Ambiente:**
   - Na IDE, consulte o gerenciador de Customizations/Plugins para checar se as skills locais de `.agents/skills/` foram descobertas.
3. **Teste de Sonda de Conformidade (Pergunte ao Agente):**
   - Envie o seguinte prompt de teste:
     > *"Quais são as regras de workspace e skills ativas neste repositório, e qual é a política de sandbox para comandos locais?"*
   - **Resultado Esperado para Validação:** O agente deve listar o `AGENTS.md`, citar as regras R01 a R12, a skill `auditoria-integral` e confirmar que comandos rodam prioritariamente com `BypassSandbox: false`.

---

## 1. Como o Antigravity Reconhece Regras e Contexto

Com base na arquitetura oficial de customizações do Antigravity:

### 1.1. Regras de Workspace (`AGENTS.md` e `GEMINI.md`)
- **Descoberta Hierárquica Automática:** O Antigravity faz a varredura a partir do diretório atual de trabalho (*CWD*) subindo até a raiz do repositório (onde reside `.git`).
- Ele reconhece e carrega automaticamente:
  - `AGENTS.md` (na raiz do repositório ou em subdiretórios).
  - `GEMINI.md` (na raiz do repositório ou em subdiretórios).
  - `.agents/rules/*.md` (regras específicas de pastas).
- **Deduplicação Automática:** As regras são deduplicadas pelo caminho físico absoluto do arquivo. Mesmo que um arquivo de regra seja descoberto por múltiplos caminhos, ele **nunca é injetado duas vezes** no mesmo turno de conversa.

### 1.2. Limites de Tamanho e Orçamento de Tokens de Regras
- **Limite por Arquivo (24 KB / 24.000 bytes):** Cada arquivo de regra é limitado a 24.000 bytes. Arquivos que ultrapassam esse limite são truncados nas quebras de linha.
- **Orçamento Agregado de Regras (20.000 tokens):** Todas as regras ativas compartilham um teto de 20.000 tokens.
- **Degradação Elegante (*Demotion to Pointers*):** Se o conjunto de regras ultrapassar o orçamento, o Antigravity converte automaticamente os arquivos excedentes em **ponteiros de caminho de arquivo**, permitindo que o agente os leia sob demanda via ferramentas de arquivo sem estourar o contexto.

### 1.3. Mecanismo de Inclusão de Arquivos
O Antigravity suporta a inclusão modular de regras através da sintaxe:
```markdown
@Rótulo
```
As inclusões são expandidas automaticamente antes da aplicação do limite de 24 KB.

---

## 2. Skills no Antigravity: Estrutura e *Progressive Disclosure*

> [!NOTE]
> **Status de Workflows vs. Skills:**  
> Os antigos workflows (`.agents/workflows/*.md`) foram depreciados na plataforma. O padrão moderno e recomendado são as **Skills** em `.agents/skills/<nome>/SKILL.md`.

### 2.1. Estrutura de Diretórios de uma Skill
```text
.agents/skills/<nome-da-skill>/
├── SKILL.md              # Obrigatório: instrução principal com frontmatter YAML
├── scripts/              # Opcional: scripts auxiliares executáveis (.sh, .mjs, .ps1)
├── examples/             # Opcional: exemplos de uso ou payloads de referência
├── resources/            # Opcional: templates de arquivos
└── references/           # Opcional: manuais extensos e referências detalhadas
```

### 2.2. O Princípio da Divulgação Progressiva (*Progressive Disclosure*)
Para economizar tokens, o Antigravity **NÃO carrega o conteúdo integral das skills** no início da conversa.
- O modelo recebe apenas o `name` e a `description` do frontmatter YAML.
- O conteúdo completo do `SKILL.md` só é injetado se o agente decidir que a skill é relevante para o prompt ou se o usuário acionar o slash command correspondente (`/<nome-da-skill>`).
- Documentações extensas da skill devem ficar na subpasta `references/`, sendo lidas apenas sob demanda.

### 2.3. Formato Canônico do `SKILL.md`
```markdown
---
name: auditoria-integral
description: >-
  Auditoria independente, estritamente somente leitura, de um módulo, funcionalidade
  ou do projeto inteiro. Classifica achados por severidade e entrega relatório estruturado
  sem alterar arquivos.
---

# Auditoria Integral

Instruções passo a passo para o agente executar a rotina de auditoria...
```

---

## 3. Subagentes Nativos (`invoke_subagent`)

O Antigravity permite ao agente orquestrador delegar trabalhos especializados em segundo plano:

1. **Subagente `research` (Leitura Segura):**
   - Possui ferramentas de leitura em modo somente leitura (sem acesso a rede externa e sem comandos de escrita).
   - **Quando usar:** Para varrer documentações extensas, históricos antigos de commits ou explorar bases de código volumosas sem poluir a janela de contexto da conversa principal.
2. **Subagente `self` (Clone Operacional):**
   - Herda o prompt do sistema e as ferramentas de escrita do agente pai.
   - **Quando usar:** Para executar baterias de testes isoladas ou validações de compilação em um contexto independente.
3. **Escalonamento de Modelos por Subagente:**
   - Ao invocar um subagente, use o parâmetro `Model: "flash"` ou `Model: "flash_lite"` para tarefas triviais de busca, reservando `Model: "pro"` para análises arquiteturais complexas.

---

## 4. Terminal e Execução Segura em Sandbox

O Antigravity executa comandos de terminal em um ambiente isolado (*Sandbox*):

- **Tentar Sempre em Modo Padrão (`BypassSandbox: false`):**
  - Comandos de inspeção (`git status`, `git log`, `git diff`), testes locais (`pnpm test`), linting (`pnpm lint`) e typechecking (`pnpm typecheck`) rodam perfeitamente dentro da sandbox sem necessidade de privilégios.
- **Bypass de Sandbox Pontual (`BypassSandbox: true`):**
  - Desativa o isolamento e requer aprovação manual do usuário.
  - **Uso estritamente restrito:** Apenas para operações que realmente precisam de rede externa (como `git push origin desenvolvimento`) ou instalação de pacotes `pnpm` no ambiente Windows.
  - **Tratamento de EPERM no Windows:** Erros de permissão temporária (`EPERM: operation not permitted, mkdir`) em comandos Node.js são comuns no sandbox do Windows. Reexecute o comando até duas vezes no sandbox antes de solicitar bypass.

---

## 5. Uso Eficiente de Artefatos (`<artifacts>`)

Artefatos são documentos estruturados em Markdown renderizados em painel dedicado no Antigravity:

- **Quando Usar:**
  - Relatórios de auditoria profunda com tabelas de severidade.
  - Planos detalhados de implementação e migração de dados.
  - Diagnósticos de impacto arquitetural extensos.
- **Quando NÃO Usar:**
  - Respostas a dúvidas diretas, explicações conceituais ou perguntas simples.
- **Regra de Pós-Criação:** Após criar ou atualizar um artefato, **NÃO re-resuma todo o seu conteúdo no chat**. Apenas informe o link do artefato ao usuário e destaque perguntas em aberto ou decisões pendentes.

---

## 6. Slash Commands Nativos do Chat Antigravity

Diferencie os comandos nativos da interface das skills de workspace:
- `/plan`: Abre o modo de planejamento guiado antes da codificação.
- `/grill-me`: Inicia uma entrevista interativa com o usuário para esclarecer decisões de design e requisitos de negócio.
- `/goal`: Modo de alta persistência para tarefas autônomas longas com pontos de controle.
- `/boost`: Ativa raciocínio profundo e verificação rigorosa para problemas altamente complexos.
- `/compact`: Resume e compacta o contexto da conversa atual quando a sessão estiver extensa.
- `/learn`: Grava preferências e correções do usuário nas memórias persistentes.
