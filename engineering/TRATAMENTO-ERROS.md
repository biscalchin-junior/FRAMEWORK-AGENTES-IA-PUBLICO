# Tratamento de Erros, Resiliência e Padrões de Falha

**Versão:** 2.0.0  
**Área:** Engenharia e Qualidade (`engineering/`)  
**Status:** Vigente  
**Classificação de Risco:** R2/R3  

---

## 1. Princípios de Tolerância a Falhas

Falhas de rede, indisponibilidade temporária de terceiros e dados corrompidos são inevitáveis em sistemas em escala. Um software sênior distingue-se pela forma como prevê, isola e se recupera dessas falhas sem degradar a integridade da base de dados.

> **Diretriz Inegociável de Engenharia (vinculada a `R02 — Revisão Adversarial` e `R11 — Transparência Radical` de [`core/PRINCIPIOS.md`](../core/PRINCIPIOS.md)):** É expressamente proibido silenciar erros ou capturar exceções sem tratamento adequado. Blocos `catch` vazios ou `except: pass` sem tratamento justificado são considerados defeitos graves de código.

---

## 2. Erros de Domínio Tipados vs Exceções de Infraestrutura

O sistema deve separar rigorosamente duas classes de erro:

```
                          ┌─────────────────────────────┐
                          │   HIERARQUIA TIPADA DE ERRO │
                          └──────────────┬──────────────┘
                                         │
                 ┌───────────────────────┴───────────────────────┐
                 ▼                                               ▼
    ┌───────────────────────────┐                   ┌───────────────────────────┐
    │     ERROS DE DOMÍNIO      │                   │  EXCEÇÕES DE INFRAESTRUTURA│
    │  (Esperados no negócio:   │                   │ (Inesperadas: queda de DB,│
    │   saldo insuficiente,     │                   │  timeout de rede, disco   │
    │   cliente inativo)        │                   │  cheio, crash de processo)│
    └───────────────────────────┘                   └───────────────────────────┘
```

1. **Erros de Domínio (*Expected Domain Errors*):** Representam resultados de negócio previsíveis. Devem ser modelados de forma explícita e tipada, adotando **`Result/Either`** ou **Exceções de Domínio Tipadas (*Typed Domain Exceptions*)**, em conformidade com a linguagem, o framework e as convenções do projeto:
   - **Abordagem `Result/Either` (Retorno Explícito por Valor):**
     ```typescript
     type Result<T, E> = { success: true; data: T } | { success: false; error: E };

     function transferFunds(from: Account, to: Account, amount: Money): Result<Receipt, InsufficientFundsError> {
       if (from.balance.isLessThan(amount)) {
         return { success: false, error: new InsufficientFundsError('Saldo insuficiente para a transferência.') };
       }
       // ...
       return { success: true, data: receipt };
     }
     ```
   - **Abordagem por Exceções de Domínio Tipadas:** Classes de exceção específicas do domínio (ex.: `InsufficientFundsError extends DomainError`) capturadas de maneira determinística por *handlers* ou *filters* na camada de aplicação/transporte e convertidas para respostas padronizadas (RFC 9457).
   - **Regra de Mapeamento Determinístico:** Qualquer que seja a estratégia adotada pelo projeto, erros de domínio esperados devem receber tratamento determinístico na camada de aplicação/transporte, sendo **proibido permitir que exceções esperadas de negócio escapem sem mapeamento e terminem em erro HTTP `500 Internal Server Error`**.
2. **Exceções Inesperadas (*Infrastructure Panics*):** Falhas catastróficas onde o fluxo não pode continuar (queda súbita de banco, indisponibilidade de driver). Devem ser capturadas por um middleware global de erros, registradas em log estruturado com stack trace e convertidas em uma resposta HTTP 500 neutra para o cliente.

---

## 3. Princípio de Falha Rápida (*Fail-Fast*)

- Valide pré-condições, argumentos e formatos no instante inicial da execução da função.
- Se uma entrada obrigatória estiver ausente ou corrompida, aborte imediatamente a operação antes de iniciar conexões com bancos, abrir transações financeiras ou disparar chamadas a APIs externas.

---

## 4. Padrões de Resiliência Distribuída

Ao se comunicar com serviços externos via rede:

### 4.1 Retentativas com Backoff Exponencial e Jitter
- Nunca executar retentativas imediatas em loop cerrado (isso provoca sobrecarga do serviço de destino — *Thundering Herd*).
- Aumentar o intervalo progressivamente com dispersão aleatória:
  $$t_{\text{espera}} = \min(t_{\text{max}}, t_{\text{base}} \times 2^{\text{tentativa}}) + \text{Random}(0, \Delta t)$$

### 4.2 Circuit Breaker (Disjuntor de Proteção)
- Monitorar a taxa de falha de chamadas para um serviço externo.
- **Fechado (*Closed*):** Operação normal. Requisições passam.
- **Aberto (*Open*):** Após atingir o limite de falhas (ex.: 50% de erro em 10 segundos), o circuito abre e rejeita requisições imediatamente sem tentar chamar o serviço em queda, retornando resposta degradada (*fallback*).
- **Semi-Aberto (*Half-Open*):** Após um tempo de espera, permite um pequeno volume de requisições de teste para verificar se o serviço de destino se recuperou.

---

## 5. Garantia de Idempotência em Transações Críticas

Operações mutáveis críticas sujeitas a retentativas de rede ou duplicidade de envio (como cobranças financeiras, movimentações de saldo, mutações contratuais ou disparos únicos) devem implementar garantias formais de idempotência via cabeçalho ou identificador explícito (**`Idempotency-Key`**).

### 5.1 Requisitos de Integridade para Controle de Idempotência
Independentemente da tecnologia adotada, a implementação deve assegurar:
1. **Persistência Confiável:** O registro da chave de idempotência, seu estado de processamento e o resultado consolidado da operação devem ser armazenados em meio durável e confiável.
2. **Escopo e Vinculação Contextual:** A chave deve ser associada de forma única ao **usuário/tenant autenticado** e à **operação/rota correspondente**, impedindo colisões acidentais ou interferência entre clientes distintos.
3. **Validação de Integridade do Payload (*Fingerprint*):** Ao receber uma chave já registrada, o backend deve verificar se os parâmetros da requisição correspondem ao payload original (ex.: via hash canônico do corpo). A reutilização da mesma chave com **payload diferente** deve ser rejeitada imediatamente com erro de conflito/validação (ex.: HTTP `409 Conflict` ou `422 Unprocessable Entity`).
4. **Proteção contra Requisições Simultâneas (*In-Flight Concurrency*):** Se uma segunda requisição com a mesma chave chegar enquanto a primeira ainda estiver em execução, o sistema deve bloquear a execução paralela duplicada (utilizando bloqueio pessimista/otimista ou restrição de unicidade), aguardando a conclusão ou retornando status de processamento em andamento (`409 Conflict` / `425 Too Early`).
5. **Consistência entre Registro de Idempotência e Negócio:** O ciclo de vida da chave deve manter consistência com os efeitos da operação de negócio, diferenciando rigorosamente operações locais no mesmo banco transacional de operações distribuídas (conforme Seção 5.2).
6. **Tratamento de Falhas e Recuperação por Ponto de Falha:** A estratégia de recuperação deve distinguir falhas ocorridas *antes* de qualquer efeito colateral externo daquelas ocorridas *após* o disparo da operação mas *antes* da confirmação local, retornando a resposta consolidada original para resultados definitivos sem reprocessar o efeito colateral.
7. **Período de Retenção Contextual:** O tempo de retenção das chaves deve ser definido proporcionalmente ao domínio de negócio e à janela máxima de retentativa dos clientes ou filas (ex.: 24 horas para APIs síncronas comuns, ou janelas superiores em fluxos financeiros e webhooks assíncronos).

### 5.2 Operações Locais vs Operações Distribuídas

1. **Operações no Mesmo Banco Transacional:**
   - Quando o registro de idempotência e os efeitos da operação de negócio pertencem ao mesmo banco de dados transacional, a implementação deve buscar **atomicidade por meio de uma única transação ACID**, gravando os efeitos de domínio e o resultado vinculado à chave na mesma unidade transacional e respeitando as restrições de unicidade e controle de concorrência.
2. **Operações Envolvendo Serviços Externos e Fronteiras de Rede:**
   - A **atomicidade ACID não pode ser presumida** quando a operação envolve chamadas a **gateways de pagamento, APIs de terceiros, filas e sistemas de mensageria, webhooks ou outros microsserviços e sistemas externos**.
   - Nesses cenários distribuídos, devem ser adotadas estratégias compatíveis com a arquitetura do sistema:
     - **Transactional Outbox:** Persistir a intenção/evento de saída na mesma transação ACID da operação local e realizar seu envio externo de forma assíncrona por um processador confiável.
     - **Idempotência no Destinatário (*Downstream Idempotency*):** Transmitir um identificador de operação estável e determinístico para que o serviço destinatário também impeça efeitos duplicados, quando suportado pelo provedor externo.
     - **Reconciliação:** Prover mecanismo de consulta ativa ou passiva (via API de consulta ou webhook de confirmação) para apurar o estado real da operação no sistema externo quando ocorrer timeout ou resposta indeterminada.
     - **Recuperação Diferenciada:** Distinguir falha anterior à execução externa (onde nenhum efeito foi produzido no destinatário) de falha posterior à execução externa, mas anterior à confirmação local.
     - **Compensação / Saga:** Quando a operação distribuída abranger múltiplos serviços e exigir ações compensatórias em caso de falha parcial, documentar explicitamente seus limites semânticos e o tratamento de estados parciais.

### 5.3 Cenário Crítico de Falha: Timeout após Execução Externa
Considere o seguinte fluxo conceitual em uma integração financeira:
1. O sistema local envia uma solicitação de cobrança ao gateway de pagamento.
2. O gateway processa e **efetiva a cobrança**.
3. A resposta do gateway se perde por **timeout ou falha de rede**.
4. O sistema local não sabe se a cobrança foi efetivada ou se falhou antes de chegar ao gateway.

- **Diretriz Obrigatória de Tratamento:** A implementação **não deve simplesmente liberar ou excluir a chave de idempotência e repetir a cobrança como se nada tivesse acontecido** (o que geraria cobrança duplicada). O sistema deve preservar o vínculo da chave, **consultar/reconciliar o estado real da operação junto ao gateway** ou **repetir a solicitação utilizando exatamente o mesmo identificador idempotente** aceito pelo provedor, conforme o contrato técnico do gateway.

### 5.4 Modelagem de Estados e Alternativas Técnicas
- **Estados da Operação e Resultado Incerto:** Rótulos como `STARTED`, `COMPLETED` e `FAILED` são **exemplos ilustrativos de modelagem, e não uma máquina de estados universal**. Em operações distribuídas, deve-se prever, quando aplicável, um **estado intermediário para resultado desconhecido ou aguardando reconciliação** (ex.: `UNKNOWN` / `PENDING_RECONCILIATION`). **Uma operação cujo resultado externo é incerto jamais deve ser marcada automaticamente como falha definitiva (`FAILED`).**
- **Independência Tecnológica e Uso do Redis:** O framework não impõe banco de dados, fila ou ferramenta específica. Tabelas com restrição de unicidade no banco transacional oferecem atomicidade para operações locais, enquanto **Redis** (ou cache distribuído equivalente) pode atuar como **mecanismo auxiliar** para *locks* de curta duração e leitura rápida, mas **não deve ser apresentado como garantia universal de integridade transacional**.
