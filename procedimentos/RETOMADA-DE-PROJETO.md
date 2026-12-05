# PROCEDIMENTO OPERACIONAL PADRÃO (POP): RETOMADA DE PROJETO E SESSÃO

> **Finalidade:** Orientar o agente de IA que acabou de ser inicializado sobre como assumir o trabalho deixado pelo agente anterior em menos de 100 tokens de contexto inicial, sem refazer diagnósticos já superados.  
> **Aplicação:** Ao receber uma frase-padrão de retomada em uma sessão nova e limpa.

---

## 1. O Ritual de Inicialização em 4 Passos (30 Segundos)

Ao receber uma frase de retomada (ex: *"Continue o roteiro docs/roteiro-auth.md na branch desenvolvimento: execute a Etapa 2"*), o agente deve seguir rigorosamente estes 4 passos:

```text
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│ 1. Checar Git e │ ──► │ 2. Ler Nota de  │ ──► │ 3. Ler Seção da │ ──► │ 4. Iniciar      │
│    Reservas     │     │    Andamento    │     │    Etapa Alvo   │     │    Execução     │
└─────────────────┘     └─────────────────┘     └─────────────────┘     └─────────────────┘
```

---

## 2. Passo a Passo Detalhado

### Passo 1: Checagem Rápida do Ambiente Git
1. Rodar `git status` e `git branch` para confirmar que a branch atual coincide com a indicada na frase de retomada.
2. Rodar `git log -3 --oneline` para ver os últimos commits e entender o último estado estável da árvore.
3. Se o projeto utiliza controle de concorrência (`sessoes-ativas.md`), conferir se não há conflito de área com outro agente.

### Passo 2: Leitura Direcionada da Nota de Andamento
1. Abrir o arquivo de roteiro ou documento citado na frase de retomada.
2. Ler a seção **Nota de Andamento** deixada pelo agente anterior:
   - **Onde parou:** Saber exatamente onde a etapa passada parou.
   - **O que falta:** Os passos concretos já desenhados.
   - **Não mexer:** Áreas frágeis que você não deve refatorar.
   - **Como verificar:** O teste que comprova que o estado anterior estava verde.
   - **Modelo recomendado:** O nível sugerido para o que falta; se o modelo ativo for outro, avise o usuário antes de começar.

### Passo 3: Leitura Exclusiva da Etapa Alvo
1. Ler exclusivamente a descrição da etapa designada (ex: `Etapa 2: Regras de Domínio`).
2. Identificar os arquivos alvo e o Critério de Pronto (*Definition of Done*).
3. **Economia de Tokens:** Não leia as seções das etapas 3, 4, 5 ou o histórico detalhado de sessões do mês passado. O foco é estritamente a etapa atual.

### Passo 4: Execução Focada
1. Confirmar em uma única frase para o usuário que entendeu a etapa e iniciar o trabalho.
   - *Exemplo de confirmação eficiente:* "Entendido. Retomando o roteiro `docs/roteiro-auth.md` a partir da Etapa 2 na branch `desenvolvimento`. Iniciando implementação dos contratos de serviço em `src/services/`."
2. Seguir normalmente o procedimento de execução de tarefas (`procedimentos/EXECUCAO-DE-TAREFAS.md`).
