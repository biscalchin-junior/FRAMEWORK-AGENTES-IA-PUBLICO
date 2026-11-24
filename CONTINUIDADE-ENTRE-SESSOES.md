# SISTEMA DE CONTINUIDADE ENTRE SESSÕES E TRANSFERÊNCIA ENTRE AGENTES

> **Status:** Protocolo Operacional Padrão (POP)  
> **Aplicação:** Transições de turno, encerramentos de bloco, roteiros em múltiplas etapas e passagem de bastão entre agentes (Claude Code $\leftrightarrow$ Antigravity $\leftrightarrow$ Cursor $\leftrightarrow$ Gemini).

---

## 1. O Problema da Perda de Contexto e a Solução do Framework

Em desenvolvimentos com IA, a continuidade falha tradicionalmente por dois motivos opostos:
1. **Perda de Memória:** O usuário abre uma nova sessão e precisa explicar tudo novamente, correndo o risco de o novo agente desfazer decisões passadas.
2. **Contexto Saturado:** O usuário mantém uma sessão aberta indefinidamente, fazendo com que o agente perca a atenção em meio a dezenas de mensagens antigas.

**A Solução do Framework:**
A continuidade **não depende da memória volátil da janela de chat**. Ela é ancorada no **disco (arquivos de tracking e roteiros)** e no **histórico do Git**.

Cada sessão opera como uma etapa atômica de uma esteira bem lubrificada:
```
┌─────────────────┐       ┌─────────────────┐       ┌─────────────────┐
│    SESSÃO 1     │       │    SESSÃO 2     │       │    SESSÃO 3     │
│  (Etapa 1: DB)  │       │ (Etapa 2: API)  │       │  (Etapa 3: UI)  │
│  • Valida testes│       │  • Valida testes│       │  • Valida testes│
│  • Commit Etapa │ ────► │  • Commit Etapa │ ────► │  • Commit Etapa │
│  • Grava Nota   │       │  • Grava Nota   │       │  • Grava Nota   │
│  • /clear       │       │  • /clear       │       │  • /clear       │
└─────────────────┘       └─────────────────┘       └─────────────────┘
         ▲                         ▲                         ▲
         └─────────────────────────┴─────────────────────────┘
                   Roteiro Persistente em docs/
```

---

## 2. Princípio "Uma Etapa por Sessão"

Para tarefas que ultrapassam um ajuste simples (ex: refatoração de um módulo, criação de uma nova funcionalidade completa, migração de banco):

1. **Criação Prévia do Roteiro:** Antes de codificar, cria-se o roteiro em `docs/roteiro-<assunto>.md`.
2. **Tabela de Etapas Atômicas:** Cada etapa recebe um número, objetivo claro, nível de modelo recomendado e critério de pronto (*Definition of Done*).
3. **Execução Isolada:** O agente executa estritamente a etapa delegada, roda os testes locais (loop fechado), gera o commit e encerra.
4. **Sem Mistura de Fases:** A etapa seguinte não é iniciada na mesma sessão saturada. O usuário fecha a sessão, abre uma nova e cola a frase-padrão de retomada.

---

## 3. A Nota de Andamento Padronizada

Ao fechar uma etapa ou interromper o trabalho antes do término, o agente deve gravar a **Nota de Andamento** no roteiro correspondente ou na mensagem final, exatamente neste formato estruturado de 4 campos:

```markdown
### NOTA DE ANDAMENTO
- **Onde parou:** [Estado exato verificado: commit, arquivo, rota ou componente validado]
- **O que falta:** [Lista ordenada dos próximos passos concretos para a próxima sessão]
- **Não mexer:** [Pontos frágeis, arquivos que estão aguardando deliberação ou áreas reservadas]
- **Como verificar:** [Comando exato de teste ou instrução de tela que prova o sucesso do que foi feito]
```

---

## 4. Protocolo Proporcional de Encerramento e Transferência

Para evitar burocracia desnecessária, o framework estabelece **dois formatos de encerramento**:

### Formato 1: Nota Curta (Para Tarefas Pequenas, Consultas ou Fixes Rápidos)
Aplicável para respostas a dúvidas conceituais, correções de sintaxe de poucas linhas ou consultas simples:
```markdown
**Resumo da Entrega:** [1 a 2 frases objetivas sobre o que foi executado]  
**Verificação Realizada:** [Comando de teste executado ou evidência encontrada]  
**Estado do Git:** [Branch ativa e confirmação de árvore limpa]
```

### Formato 2: Protocolo Estruturado Completo (Para Entregas de Código, Módulos ou Troca de Agentes)
Obrigatório em conclusão de etapas de roteiro, refatorações, criação de endpoints/telas ou quando a próxima sessão for assumida por outro agente:

```markdown
### PROTOCOLO DE ENCERRAMENTO E TRANSFERÊNCIA ENTRE AGENTES

1. **Objetivo da Sessão:** [O que foi solicitado e qual etapa do roteiro foi executada]
2. **O que foi analisado:** [Lista de arquivos, rotas e documentos lidos]
3. **O que foi modificado:** [Lista de arquivos alterados com breve justificativa técnica]
4. **O que foi testado e resultado:** [Comandos de validação rodados com as saídas reais coladas]
5. **O que não foi testado:** [Limitações de infraestrutura, mocks utilizados ou testes pendentes]
6. **Conferência visual pendente:** [Instrução para o usuário abrir a tela localmente se houver interface]
7. **Riscos e decisões pendentes:** [Efeitos colaterais potenciais e dúvidas em aberto]
8. **Estado do Git e Proteção da Main:** [Branch atual, hash do commit local e confirmação de que produção não foi tocada]
9. **Transferência e Próxima Ação:** 
   - *Nota de Andamento:* (Onde parou / O que falta / Não mexer / Como verificar)
   - *Modelo Recomendado para a Próxima Etapa:* [Opus / Sonnet / Haiku ou Pro / Flash]
   - *Frase-Padrão para Retomada:* [Frase exata pronta para o usuário colar na próxima sessão]
```

---

## 5. Frases-Padrão de Retomada

O agente que encerra a sessão deve fornecer a frase exata que o usuário colará no próximo agente. 

### Exemplos Prontos:

#### Para continuação de roteiro:
> *"Continue o roteiro `docs/roteiro-faturamento.md` na branch `desenvolvimento`: execute a Etapa 3 (Criação de Webhooks). Leia a Nota de Andamento e a seção da Etapa 3 antes de iniciar."*

#### Para retomada após análise ou auditoria:
> *"Com base no relatório de diagnóstico aprovado em `docs/auditorias/relatorio-auth.md`, implemente a recomendação ACH-01 na branch `feature/fix-auth`. Rode a suíte de testes ao final."*

#### Para correção de pendência do backlog:
> *"Resolva a pendência pendente do tema `docs/temas/cartoes.md` referente ao item PEND-04. Siga o escopo aprovado e respeite os critérios de qualidade."*

---

## 6. Controle de Concorrência entre Sessões e Worktrees

Quando múltiplos agentes ou sessões estiverem ativos no mesmo repositório (ex: um trabalhando em backend via Claude Code e outro em frontend via Antigravity em branches/worktrees distintas):

1. **Registro Central Fora do Git:** Projetos com trabalho paralelo devem manter um arquivo de tracking local compartilhado (ex: `../<projeto>-dados/sessoes-ativas.md` ou `.agents/sessoes-ativas.md`).
2. **Regra de Reserva:** Antes de modificar arquivos compartilhados, o agente consulta a lista. Se uma área ou pasta estiver reservada por outra sessão, ele não toca nela e avisa o usuário.
3. **Check-in e Check-out:** Ao iniciar uma sessão paralela, o agente anota a data, o agente e a pasta em que está atuando; ao encerrar, remove seu registro.
4. **Isolamento de Stash:** Não utilizar `git stash` compartilhado sem nomeação explícita (`git stash save "nome-da-sessao"`).
