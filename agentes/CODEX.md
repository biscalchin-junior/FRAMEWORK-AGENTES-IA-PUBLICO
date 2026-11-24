# MANUAL OPERACIONAL PARA OPENAI CODEX E ECOSSISTEMA OPENAI

> **Status:** Adaptador Técnico Especializado  
> **Destinatários:** OpenAI Codex CLI, ChatGPT Advanced Data Analysis / Code Interpreter e agentes baseados em OpenAI API.  
> **Fonte Central:** Todas as normas de engenharia, governança, 8 níveis de precedência normativa, R01 a R12 e padrões de Git residem em `AGENTS.md`.

---

## 📋 FICHA TÉCNICA E COMPROVAÇÃO DO ADAPTADOR

| Item | Especificação Verificada |
|---|---|
| **Ferramenta e Versão Verificadas** | OpenAI Codex CLI / ChatGPT Code Interpreter (GPT-4o, o1, o3-mini runtime) |
| **Data da Última Revisão** | Novembro de 2026 |
| **Documentação Oficial Consultada** | - [OpenAI Platform Documentation](https://platform.openai.com/docs)<br>- [OpenAI System Messages & Instructions Best Practices](https://platform.openai.com/docs/guides/prompt-engineering)<br>- [OpenAI Function Calling & Tool Use Specifications](https://platform.openai.com/docs/guides/function-calling)<br>- [OpenAI Code Execution Environment Specs](https://platform.openai.com/docs/assistants/tools/code-interpreter) |

### Matriz de Funcionalidades Efetivamente Suportadas:

| Funcionalidade | Suporte | Comportamento Operacional |
|---|:---:|---|
| Descoberta Nativa de `AGENTS.md` | ⚠️ Condicional| Suportado em ferramentas que implementam o padrão de workspace; na API requer injeção no system prompt. |
| Inclusão `@<arquivo>` | ❌ Não | Não suportado na API padrão (requer pré-processamento de contexto). |
| Execução em Sandbox Local | ✅ Nativo | Ambientes tipo Code Interpreter executam comandos em sandbox isolado. |
| Raciocínio Profundo / Cadeias | ✅ Nativo | Modelos da família `o1` / `o3` realizam chain-of-thought interno extensivo. |
| Seleção de Modelos | ✅ Nativo | Alternância entre modelos rápidos (`gpt-4o-mini`), padrão (`gpt-4o`) e raciocínio (`o1`, `o3-mini`). |
| Skills em `.agents/skills/` | ❌ Não | Requer conversão para declarações de ferramentas (*tool definitions / function calling*). |
| Hooks de Pré-Execução de Terminal | ❌ Não | Requer wrappers de script externos. |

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

Para ferramentas e clientes que operam com a API OpenAI ou interfaces Codex:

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

- **Modelos de Raciocínio Profundo (`o1`, `o3-mini`):**
  - Auditorias completas de segurança e isolamento multi-tenant.
  - Modelagem relacional e resolução de concorrência ou deadlocks.
  - Revisão adversarial de alterações em regras financeiras ou de pagamento.
- **Modelos Padrão (`gpt-4o`):**
  - Implementação de funcionalidades diárias, endpoints, rotas e componentes de UI.
  - Escrita e execução de testes automatizados.
  - Atualização contínua de documentação técnica.
- **Modelos Leves e Rápidos (`gpt-4o-mini`):**
  - Tarefas mecânicas, formatação, linting e checagens de sintaxe.
  - Coleta rápida de arquivos e triagem de logs de compilação.
