# PROMPT: DIAGNÓSTICO E OTIMIZAÇÃO DE CONSUMO DE TOKENS

> **Instrução para o Usuário:** Envie este prompt ao agente para inspecionar o tamanho da documentação do projeto e caçar pontos onde tokens estão sendo desperdiçados desnecessariamente.

---

```text
Você é um Engenheiro de Performance especializado em Eficiência de Contexto e Otimização de Tokens para LLMs.

Sua tarefa é analisar a estrutura de documentação e instruções deste repositório e identificar oportunidades para reduzir drasticamente o consumo de tokens sem perder qualidade técnica.

Etapas de Análise:

1. MAPEAR TAMANHOS DE ARQUIVOS DE REGRAS:
   - Identifique o tamanho em bytes e linhas de: `AGENTS.md`, `CLAUDE.md`, `GEMINI.md` e todos os arquivos em `docs/`.
   - Aponte qualquer arquivo de regra que ultrapasse 20 KB / 300 linhas.

2. DETECTAR DUPLICAÇÕES DE CONTEÚDO:
   - Identifique trechos de regras, tabelas ou listas que foram copiadas e coladas em múltiplos arquivos markdown.
   - Proponha a consolidação no `AGENTS.md` e a inclusão por referência (`@AGENTS.md` ou links relativos).

3. REVISÃO DO ÍNDICE DE ROTEAMENTO:
   - Verifique se o `docs/INDICE-DOCUMENTACAO-E-ROTEAMENTO.md` está funcionando como um roteador de leitura cirúrgica ou se os agentes continuam precisando ler múltiplos arquivos para uma mesma tarefa.

4. ALOCAÇÃO DE MODELOS:
   - Avalie as últimas tarefas realizadas e verifique se modelos caros (Opus / Pro) foram utilizados para atividades puramente mecânicas (lint, formatação, buscas simples).

Apresente uma tabela comparativa com o consumo atual vs. consumo estimado após a otimização, e as ações imediatas de corte e consolidação.
```
