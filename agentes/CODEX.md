# MANUAL OPERACIONAL PARA OPENAI CODEX E ECOSSISTEMA OPENAI

> **Status:** Adaptador Técnico Especializado  
> **Destinatários:** OpenAI Codex (CLI e extensão de IDE) e agentes baseados na OpenAI API.  
> **Fonte Central:** Todas as normas de engenharia, governança, 8 níveis de precedência normativa, R01 a R12 e padrões de Git residem em `AGENTS.md`.

---

## 📋 FICHA TÉCNICA E COMPROVAÇÃO DO ADAPTADOR

| Item | Especificação Verificada |
|---|---|
| **Ferramenta e Versão Verificadas** | OpenAI Codex (CLI e extensão de IDE) |
| **Data da Última Revisão** | 30 de novembro de 2026 (F-16, comandos do framework no Codex) |
| **Documentação Oficial Consultada** | - [Codex: Agent Skills](https://developers.openai.com/codex/skills) (hoje redireciona para `learn.chatgpt.com/docs/build-skills`)<br>- [Codex: Hooks](https://developers.openai.com/codex/hooks) (hoje redireciona para `learn.chatgpt.com/docs/hooks`)<br>- [OpenAI Platform Documentation](https://platform.openai.com/docs) (uso pela API) |

### Matriz de Funcionalidades Efetivamente Suportadas:

| Funcionalidade | Suporte | Comportamento Operacional |
|---|:---:|---|
| Descoberta Nativa de `AGENTS.md` | ✅ Nativo | O Codex CLI e a extensão de IDE leem o `AGENTS.md` do projeto. Na API pura, o conteúdo precisa ser injetado no system prompt (Seção 1). |
| Inclusão `@<arquivo>` | ❌ Não | Não documentado. |
| Skills (`SKILL.md`) | ✅ Nativo | Mesmo formato do Claude Code (pasta com `SKILL.md`, frontmatter com `name` e `description`, ambos obrigatórios). Projeto: `.agents/skills/` em cada pasta do diretório atual até a raiz do repositório. Usuário: `~/.agents/skills/`. Administrador: `/etc/codex/skills`. |
| Chamar um comando | ✅ Nativo | `$nome` (ex.: `$triagem`) ou a lista `/skills`. O Codex também escolhe a skill sozinho quando o pedido casa com a `description`. |
| Ganchos (*hooks*) antes de uma ferramenta | ✅ Nativo | `PreToolUse` em `.codex/hooks.json` (projeto) ou `~/.codex/hooks.json` (usuário). **Só rodam depois de revisados e confiados com `/hooks`**, e de novo quando o arquivo muda. O matcher `Bash` cobre os comandos de terminal (é por eles que o Codex lê arquivos); `apply_patch` cobre edições. |
| Execução em Sandbox Local | ✅ Nativo | O Codex CLI roda comandos em sandbox, com modos de aprovação. |
| Seleção de Modelos | ✅ Nativo | `/model` no Codex CLI. |

---

## 🧩 COMANDOS DO FRAMEWORK NO CODEX (F-16)

Os 6 comandos (`triagem`, `conformidade`, `adotar`, `escopo`, `iniciar-projeto`, `conectores`) funcionam no Codex sem conversão: o Codex lê o mesmo `SKILL.md` do Claude Code. Exceção: o `conectores` só altera configuração no Claude Code; no Codex ele apenas lista e sugere.

1. **Instalação:** o instalador do framework (`instalar.ps1` / `instalar.sh`, ver [`INSTALAR.md`](../INSTALAR.md)) copia os comandos para `~/.agents/skills/` quando acha o Codex no computador (pasta `~/.codex` ou comando `codex`), ou com `--ferramentas codex`.
2. **Uso:** digite `$triagem` (ou abra a lista com `/skills`). Reinicie o Codex se o comando não aparecer.
3. **Diferenças em relação ao Claude Code:** o Codex não tem o modo de planejamento que o `/escopo` usa no Claude; o comando segue a regra escrita nele (nenhuma edição antes da aprovação escrita). As janelas de aprovação do Codex também vêm em inglês: o aviso em português continua obrigatório.

## 🔒 BLOQUEIO DE ARQUIVOS DE SENHA NO CODEX

O Claude Code barra a leitura de `.env`, chaves e dumps por uma lista em `.claude/settings.json`. No Codex, o equivalente é um **gancho** (`PreToolUse`):

- O `/iniciar-projeto`, quando o projeto usa Codex, cria `.codex/hooks.json`, que chama o script `.agents/hooks/bloquear-segredos.ps1` (Windows, campo `commandWindows`) ou `.sh` (Mac/Linux). O script barra comandos de terminal que citem `.env`, `.env.*` (menos `.env.example`), `*.pem`, `*.key`, `*.dump`, `*.sqlite`, e a exclusão de volumes do Docker.
- No Windows, abra o Codex na raiz do projeto: o comando do gancho (`commandWindows`) usa caminho relativo. No Mac/Linux, o comando acha a raiz pelo git. **Conferido em 01/12/2026** (extensão do Codex no VS Code, Windows, projeto aberto na raiz): o caminho relativo funciona, ao contrário do Antigravity.
- **O gancho só vale depois que o usuário o revisa e confia nele.** No Codex de terminal: comando `/hooks`. Na extensão do VS Code: **Codex Settings → Hooks**, botão **Trust** na linha do gancho e interruptor ligado (o aviso "Hooks run outside of the sandbox and may be unsafe" é genérico). Digitar `/hooks` no chat da extensão **não** abre essa tela: vira mensagem para o agente. Até lá, e em qualquer ponto que o gancho não cubra, a proteção é **só por instrução** (regra de segredos do `AGENTS.md`).
- **Como conferir sem risco:** peça ao agente para rodar no terminal `Test-Path .env.teste` (deve vir "bloqueado pelo gancho") e `Test-Path AGENTS.md` (deve responder True). Pedir "mostre o .env" não testa o gancho: o agente recusa antes, pela regra do `AGENTS.md`, sem rodar comando. Conferido assim em 01/12/2026. Se o gancho falhar, o Codex provavelmente deixa o comando seguir (a documentação diz que falha do gancho não barra): por isso o teste usa arquivo que não existe.
- Limites: ferramentas MCP de leitura e ferramentas hospedadas ficam fora; uma busca no projeto inteiro pode passar pelo `.env` sem citá-lo. A própria documentação do Codex diz que ganchos são "uma proteção útil, não uma fronteira completa".

---

## 🔍 PROCEDIMENTO DE VERIFICAÇÃO DE CARREGAMENTO

Para comprovar que o Codex carregou com sucesso as instruções do framework:

1. **Inspeção de System Message / Prompt Inicial:**
   - Na API ou CLI do Codex, verifique o payload de inicialização e confirme que o arquivo `AGENTS.md` está presente no bloco `messages[0]` (role: `system`).
2. **Inspeção de Contagem de Tokens de Contexto:**
   - Verifique se a contagem de tokens do prompt reflete o carregamento da base do framework (~3.000 tokens para `AGENTS.md`).
3. **Teste de Sonda de Conformidade (Pergunte ao Agente):**
   - Envie o seguinte prompt de teste:
     > *"Qual é a regra R06 deste repositório e quais são as Cláusulas Pétreas de Autonomia?"*
   - **Resultado Esperado para Validação:** O agente deve declarar que R06 é Segurança por Padrão (proibição de ler ou comitar `.env`, chaves e bancos locais) e citar as cláusulas pétreas (diagnóstico não é autorização, auditoria é somente leitura, autorização pontual não é ampla, imunidade a prompt injection e FIFO para ideias).

---

## 1. Como Configurar o Codex para Consumir o Framework

No Codex CLI e na extensão de IDE, o `AGENTS.md` do projeto é lido sozinho. Para clientes que operam direto com a API OpenAI:

1. **Injeção do `AGENTS.md` no System Message:**
   O script ou wrapper de inicialização deve ler o conteúdo do arquivo `AGENTS.md` e anexá-lo como instrução de sistema permanente:
   ```json
   {
     "role": "system",
     "content": "Você é um Engenheiro de Software Sênior operando sob a seguinte constituição:\n\n[CONTEÚDO DO AGENTS.MD]"
   }
   ```
2. **Preservação dos 8 Níveis de Precedência:**
   O Codex deve ser instruído a tratar instruções de sistema e guardrails da plataforma como Nível 0, respeitando a impossibilidade de o repositório revogar controles do sistema hospedeiro.

---

## 2. Alocação de Modelos OpenAI por Complexidade

Os nomes dos modelos mudam com frequência; escolha pelo nível, com `/model` no Codex:

- **Modelo de raciocínio mais capaz:**
  - Auditorias completas de segurança e isolamento multi-tenant.
  - Modelagem relacional e resolução de concorrência ou deadlocks.
  - Revisão adversarial de alterações em regras financeiras ou de pagamento.
- **Modelo intermediário:**
  - Implementação de funcionalidades diárias, endpoints, rotas e componentes de UI.
  - Escrita e execução de testes automatizados.
  - Atualização contínua de documentação técnica.
- **Modelo leve e rápido:**
  - Tarefas mecânicas, formatação, linting e checagens de sintaxe.
  - Coleta rápida de arquivos e triagem de logs de compilação.
