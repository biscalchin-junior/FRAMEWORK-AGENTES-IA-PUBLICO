# PROTOCOLO DE CONTINUIDADE E TRANSIÇÃO ENTRE SESSÕES

> **Área:** `core/` — Governança Universal  
> **Status:** Norma Operacional de Transição de Contexto  
> **Aplicação:** Todos os agentes de IA em encerramentos, pausas de desenvolvimento e passagens de bastão.

---

## 1. O Princípio "Uma Etapa por Sessão"

A maior causa de alucinações e perda de controle em desenvolvimento com IA é a saturação da janela de contexto decorrente de conversas longas e monótonas com dezenas de turnos.

> [!IMPORTANT]
> **A Continuidade Reside no Disco e no Git, Não no Chat.**  
> O agente que inicia uma nova sessão não deve precisar ler um histórico de 50 mensagens anteriores. Ele deve ser capaz de retomar o trabalho em menos de 100 tokens, lendo apenas a **Nota de Andamento** e o último commit.

### O Ciclo Atômico de Sessão:
1. Uma única etapa do roteiro é executada por sessão.
2. A etapa é validada em loop fechado (`typecheck` + testes locais).
3. O commit da etapa é gerado.
4. A Nota de Andamento é atualizada no roteiro ou emitida no protocolo final.
5. A sessão é limpa (`/clear` no Claude ou nova aba no Antigravity) para a próxima etapa.

---

## 2. A Estrutura Canônica da Nota de Andamento

Ao finalizar um bloco funcional ou interromper uma tarefa antes da conclusão, o agente deve obrigatoriamente registrar a Nota de Andamento exatamente nestes 4 campos:

```markdown
### NOTA DE ANDAMENTO
- **Onde parou:** [Estado exato verificado: commit, arquivo, rota ou componente validado]
- **O que falta:** [Lista ordenada dos próximos passos concretos para a próxima sessão]
- **Não mexer:** [Pontos frágeis, arquivos que estão aguardando deliberação ou áreas reservadas]
- **Como verificar:** [Comando exato de teste ou instrução de tela que prova o sucesso do que foi feito]
```

---

## 3. Frases-Padrão de Retomada Ágil

O agente que encerra a sessão deve fornecer ao usuário a frase pronta para colar na sessão seguinte.

### Exemplos Prontos de Retomada:
- **Para Continuação de Roteiro:**  
  > *"Continue o roteiro docs/roteiros/faturamento.md na branch desenvolvimento: execute a Etapa 3 (Criação de Webhooks). Leia a Nota de Andamento e a seção da Etapa 3 antes de iniciar."*
- **Para Retomada de Correção de Bug:**  
  > *"Retome a resolução do item OP-14 na branch fix/auth. Leia a Nota de Andamento no commit anterior e implemente o tratamento de senha nula."*

---

## 4. Gestão de Concorrência entre Sessões e Worktrees

Em projetos em que múltiplos agentes ou desenvolvedores operam simultaneamente em branches ou pastas distintas (`git worktree`):
1. **Registro Central de Sessões:** Projetos com concorrência devem manter um arquivo local de tracking (ex: `.agents/sessoes-ativas.md` ou pasta externa).
2. **Reserva Preventiva:** Antes de iniciar a edição de arquivos compartilhados, o agente verifica se a área está reservada por outra sessão ativa. Se estiver, pausa e alerta o usuário.
3. **Check-out de Liberação:** Ao encerrar seu turno, o agente remove sua reserva da lista compartilhada.
4. **Isolamento de Stash:** Proibido rodar `git stash` genérico sem nomeação de sessão (`git stash push -m "sessao-agente-x"`).
