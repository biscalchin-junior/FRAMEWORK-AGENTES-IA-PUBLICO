# MANUAL OPERACIONAL PARA GEMINI CLI E GEMINI.MD

> **Status:** Adaptador Técnico Especializado  
> **Hierarquia:** Este arquivo especializa as regras operacionais para o ecossistema Gemini CLI. Todas as normas centrais de conduta, arquitetura, segurança, 8 níveis de precedência e regras R01 a R12 estão no `AGENTS.md`.

---

## 📋 FICHA TÉCNICA E COMPROVAÇÃO DO ADAPTADOR

| Item | Especificação Verificada |
|---|---|
| **Ferramenta e Versão Verificadas** | Google Gemini CLI (v0.x / Gemini Developer API Tools) & Google AI Studio CLI |
| **Data da Última Revisão** | Novembro de 2026 |
| **Documentação Oficial Consultada** | - [Google Gemini API Documentation](https://ai.google.dev/gemini-api/docs)<br>- [Gemini System Instructions Architecture](https://ai.google.dev/gemini-api/docs/system-instructions)<br>- [Gemini Context Caching Guide](https://ai.google.dev/gemini-api/docs/caching)<br>- [Google Generative AI CLI / SDK Reference](https://ai.google.dev/api) |

### Matriz de Funcionalidades Efetivamente Suportadas:

| Funcionalidade | Suporte | Comportamento Operacional |
|---|:---:|---|
| Leitura Nativa de `GEMINI.md` | ✅ Nativo | Descoberto e montado no contexto a partir da raiz e pastas de trabalho. |
| Leitura de `AGENTS.md` | ⚠️ Parcial | Depende de configuração de contexto ou referência explícita no prompt inicial. |
| Context Caching | ✅ Nativo | Tokens estáticos de `AGENTS.md` e regras são cacheados para redução de custo. |
| Escalonamento de Modelos | ✅ Nativo | Seleção de modelos via flag `--model` (ex: `gemini-2.5-pro`, `gemini-2.5-flash`). |
| Janela Estendida de Contexto | ✅ Nativo | Suporte a janelas de 1M a 2M tokens com atenção multimodal. |
| Hooks de Terminal Pre-Execution | ❌ Não | Requer scripts externos de shell (ex: bash/zsh wrapper) para travas de Git. |
| Subagentes Paralelos Nativos | ❌ Não | Execução estritamente linear via CLI direta; sem suporte nativo a subagentes. |

---

## 🔍 PROCEDIMENTO DE VERIFICAÇÃO DE CARREGAMENTO

Para comprovar que o Gemini CLI carregou com sucesso as instruções do framework:

1. **Inspeção de Inicialização com Flag de Debug:**
   - Execute a CLI com a flag `--verbose` ou `--debug`:
     ```bash
     gemini chat --debug
     ```
   - Verifique se o conteúdo de `GEMINI.md` ou `AGENTS.md` consta na montagem da mensagem de sistema (*system instruction*).
2. **Inspeção de Caching de Tokens:**
   - Verifique na resposta da API o campo `cached_content_token_count`. Ele comprova que o arquivo de governança foi carregado e cacheado na infraestrutura do Gemini.
3. **Teste de Sonda de Conformidade (Pergunte ao Agente):**
   - Envie o seguinte prompt de teste:
     > *"Quais são os 3 Níveis de Autonomia e a regra R03 definidos na governança deste projeto?"*
   - **Resultado Esperado para Validação:** O agente deve citar os níveis de autonomia (Permitida, Condicionada e Obrigatória) e declarar que R03 exige evidência empírica ("Sem evidência é hipótese"), comprovando a leitura das regras centrais.

---

## 1. Como o Gemini Reconhece Instruções

O ecossistema Gemini (tanto via CLI oficial quanto em integrações de IDE) busca nativamente por arquivos chamados `GEMINI.md` a partir da raiz do workspace e em subdiretórios específicos.

### 1.1. Estratégia de Não-Duplicação
Para evitar divergências conceituais entre agentes, o arquivo `GEMINI.md` na raiz do projeto atua como uma ponte especializada:

```markdown
# Instruções Operacionais do Projeto — Gemini

Todas as regras centrais de governança, precedência normativa (8 níveis), regras operacionais (R01 a R12),
níveis de autonomia e padrões de Git estão centralizados em `AGENTS.md`.
Este documento complementa com as diretrizes específicas de execução no ecossistema Gemini.
```

---

## 2. Alocação de Modelos Gemini por Complexidade

O ecossistema Gemini oferece uma família de modelos balanceada entre raciocínio analítico e altíssima velocidade com baixo custo de tokens:

- **Gemini Pro (Raciocínio Profundo):**
  - Auditorias completas de código e arquitetura.
  - Segurança, políticas de permissão, criptografia e validação de tokens.
  - Modelagem relacional e integridade de schemas de banco de dados.
  - Análise de impacto de refatorações complexas.
- **Gemini Flash (Padrão de Engenharia Diária):**
  - Implementação de endpoints, controladores, serviços e testes.
  - Criação de interfaces de usuário, formulários e componentes visuais.
  - Manutenção e documentação técnica regular.
- **Gemini Flash-Lite (Alta Velocidade e Baixo Custo):**
  - Execução de tarefas mecânicas, linting, formatação e checagens de sintaxe.
  - Coleta rápida de arquivos e varreduras de logs de erro.

---

## 3. Gestão de Contexto e Janela Estendida

Embora a arquitetura Gemini possua janelas de contexto extremamente amplas (suportando milhões de tokens), a política do framework permanece inalterada:

> [!IMPORTANT]
> **Janela Ampla NÃO É Licença para Desperdício.**  
> Carregar arquivos gigantescos sem necessidade dilui a atenção do modelo, aumenta o tempo de resposta e gera custos desnecessários.

- **Leitura Sob Demanda:** Mesmo com capacidade para ler centenas de arquivos, o agente Gemini deve manter a disciplina de ler apenas o módulo relevante indicado pelo índice de documentação (`docs/INDICE-DOCUMENTACAO-E-ROTEAMENTO.md`).
- **Evidência em Saídas de Terminal:** O Gemini deve inspecionar as saídas reais de comandos locais antes de concluir qualquer tarefa, citando os dados concretos no resumo final.
