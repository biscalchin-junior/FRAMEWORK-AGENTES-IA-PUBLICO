# PROCEDIMENTO OPERACIONAL PADRÃO (POP): EXECUÇÃO DE TAREFAS DE DESENVOLVIMENTO

> **Finalidade:** Definir o fluxo de trabalho obrigatório para implementação de código, telas, APIs, correções de bugs e refatorações autorizadas.  
> **Aplicação:** Todos os agentes de IA durante a execução ativa de tarefas.

---

## 1. O Ciclo de Vida da Tarefa em 6 Etapas

```text
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│ 1. Reconhecer   │ ──► │ 2. Mapear       │ ──► │ 3. Implementar  │
│    Escopo       │     │    Impacto      │     │    Cirurgicamente│
└─────────────────┘     └─────────────────┘     └─────────────────┘
         │
         ▼
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│ 4. Loop Fechado │ ──► │ 5. Sincronizar  │ ──► │ 6. Commit e     │
│    de Testes    │     │    Documentação │     │    Encerramento │
└─────────────────┘     └─────────────────┘     └─────────────────┘
```

---

## 2. Passo a Passo Operacional

### Etapa 1: Reconhecimento do Escopo e Branch Ativa
1. Executar `git status` e `git branch` para verificar em qual branch o trabalho está iniciando.
   - **Alerta:** Se estiver na branch `main` ou branch protegida, **PARE IMEDIATAMENTE** e alterne para a branch de desenvolvimento autorizada.
2. Ler a especificação do item no cronograma ou no roteiro.
3. Delimitar estritamente quais arquivos e funções pertencem à tarefa.

### Etapa 2: Mapeamento de Impacto e Reaproveitamento
1. Pesquisar na base de código se já existem tipos, funções utilitárias ou componentes reutilizáveis para não recriar a roda (R05).
2. Avaliar se a mudança altera contratos de API, schemas de banco ou permissões de usuário (R04).
3. Se identificar que a alteração afeta contratos públicos consumidos por múltiplos módulos, formular a proposta e solicitar confirmação (Autonomia Nível 2).

### Etapa 3: Implementação Cirúrgica
1. Modificar estritamente os arquivos necessários para atender ao requisito.
2. Preservar todas as docstrings, tipagens e comentários já existentes no código.
3. **Proibição de Desvios de Escopo:** Não refatore código não relacionado, não troque bibliotecas de terceiros e não altere formatação de arquivos que não fazem parte da tarefa.

### Etapa 4: Validação em Loop Fechado (*Closed-Loop Verification*)
Antes de qualquer commit, rodar a suíte integrada:
1. `typecheck`: Garantir compilação com zero erros de tipo.
2. `lint`: Garantir código sem violações de estilo.
3. `test`: Rodar a suíte de testes unitários e de integração afetada pela mudança.
4. Se algum teste quebrar: analise o erro, corrija a causa-raiz e rode novamente. Não prossiga até o terminal retornar verde.

### Etapa 5: Sincronização da Documentação Técnica
1. Se novos endpoints foram criados: atualizar `docs/REFERENCIA-API.md`.
2. Se o modelo de dados mudou: atualizar `docs/MODELO-DE-DADOS.md`.
3. Se uma regra de negócio foi ajustada: atualizar `docs/regras-negocio.md`.

### Etapa 6: Commit Semântico e Protocolo de Encerramento
1. Rodar `git status` para confirmar que apenas os arquivos da tarefa estão modificados.
2. Criar o commit no padrão Conventional Commits com o ID da tarefa (ex: `feat(billing): adiciona suporte a webhook de pagamento [OP-14]`).
3. Emitir o **Protocolo Proporcional de Encerramento** (com evidências empíricas de que o código funciona).
4. Deixar a **Nota de Andamento** e a frase de retomada.
