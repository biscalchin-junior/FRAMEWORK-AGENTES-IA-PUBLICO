# GUIA DE INÍCIO RÁPIDO — APLICAÇÃO DO FRAMEWORK EM 5 MINUTOS

Este guia rápido ensina como utilizar o **Framework Universal de Orientação para Agentes de IA** em qualquer novo projeto de software ou em um repositório existente que precise de governança.

---

## Cenário 1: Você está criando ou iniciando um Novo Projeto

Quando você criar um novo repositório ou pasta de projeto, siga estes 3 passos:

### Passo 1: Abra o novo projeto no seu editor ou terminal
Certifique-se de que o agente de IA (Claude Code, Antigravity, Cursor, etc.) esteja apontado para a raiz do seu novo projeto.

### Passo 2: Copie e execute o Prompt Master de Inicialização
Abra o arquivo [`prompts/INICIALIZAR-NOVO-PROJETO.md`](./prompts/INICIALIZAR-NOVO-PROJETO.md) deste framework.
Copie o prompt integral e envie para o agente no novo projeto.

### Passo 3: Forneça as respostas de alinhamento
O agente executará o reconhecimento e fará breves perguntas sobre:
- O nome e propósito do produto.
- O segmento de negócio (ex: financeiro, imobiliário, SaaS, e-commerce, saúde, utilitário).
- A stack tecnológica pretendida (caso ainda não existam arquivos de código).
- Quais ferramentas de IA você utilizará ativamente (Claude Code, Antigravity, Gemini, etc.).

O agente gerará automaticamente a estrutura personalizada:
- `AGENTS.md` (Constituição central do projeto)
- `CLAUDE.md` (Instruções Claude Code com `@AGENTS.md`)
- `GEMINI.md` ou `.agents/` (Instruções Antigravity / Gemini)
- `docs/` estruturado com índice temático e modelos de decisões

---

## Cenário 2: Você quer aplicar a governança em um Projeto Já Existente

Se o projeto já possui código, commits e histórico:

### Passo 1: Abra o projeto existente
Abra a raiz do projeto no seu ambiente habitual de desenvolvimento.

### Passo 2: Execute o Procedimento de Análise de Projeto Existente
Copie as instruções de [`procedimentos/ANALISE-DE-PROJETO-EXISTENTE.md`](./procedimentos/ANALISE-DE-PROJETO-EXISTENTE.md) e envie ao agente.

### Passo 3: Revisão do Diagnóstico
O agente NÃO modificará seu código de aplicação. Ele irá:
1. Mapear as tecnologias em uso (`package.json`, `pom.xml`, `requirements.txt`, etc.).
2. Identificar ausência de documentação, decisões em aberto ou riscos de segurança.
3. Extrair regras implícitas de negócio e criar a documentação necessária.
4. Entregar os arquivos de governança (`AGENTS.md`, `CLAUDE.md`, etc.) ajustados exatamente à sua arquitetura.

---

## Regra de Ouro da Interação com os Agentes

Quando você for pedir qualquer tarefa para um agente em um projeto governado por este framework:

> **Lembre-se:** Você não precisa repetir regras como "não invente código", "escreva testes" ou "não altere a main".  
> O agente já leu o `AGENTS.md` e está obrigado a seguir as 12 Regras de Trabalho (R01 a R12).

### Exemplo de Solicitação Eficiente:
> *"Implemente a funcionalidade X conforme o item OP-15 do nosso cronograma. Siga o escopo aprovado, respeite os critérios de qualidade e deixe o protocolo de encerramento ao final."*

### Exemplo de Solicitação para Auditoria:
> *"Execute uma auditoria integral no módulo de autenticação. Modo estritamente somente leitura. Apresente os achados pela matriz de criticidade com evidências e recomendações."*

---

## Onde encontrar cada modelo

- Para criar um cronograma com fila de tarefas numeradas: [`modelos/MODELO-ROADMAP.md`](./modelos/MODELO-ROADMAP.md)
- Para criar o índice de pendências temáticas: [`modelos/MODELO-FILA-DE-TAREFAS.md`](./modelos/MODELO-FILA-DE-TAREFAS.md)
- Para registrar uma decisão arquitetural (ADR): [`modelos/MODELO-DECISOES.md`](./modelos/MODELO-DECISOES.md)
- Para criar a skill de auditoria no Antigravity: [`catalogo/INDICE-DE-SKILLS-E-WORKFLOWS.md`](./catalogo/INDICE-DE-SKILLS-E-WORKFLOWS.md)
