# Observabilidade, Telemetria e Métricas de Confiabilidade

**Versão:** 2.0.0  
**Área:** Engenharia e Qualidade (`engineering/`)  
**Status:** Vigente  
**Classificação de Risco:** R2/R3  

---

## 1. Princípios de Observabilidade Moderna

Observabilidade é a capacidade de inferir os estados internos de um sistema a partir de suas saídas externas. Em arquiteturas complexas assistidas por microsserviços, filas e agentes de IA, o monitoramento reativo tradicional é insuficiente.

O framework adota o padrão aberto **OpenTelemetry (OTel)** como base neutra para instrumentação de código, métricas e rastreabilidade distribuída.

---

## 2. Os Três Pilares da Observabilidade

```
                       ┌─────────────────────────────────────┐
                       │   OS 3 PILARES DA OBSERVABILIDADE   │
                       └──────────────────┬──────────────────┘
                                          │
            ┌─────────────────────────────┼─────────────────────────────┐
            ▼                             ▼                             ▼
┌───────────────────────┐     ┌───────────────────────┐     ┌───────────────────────┐
│       MÉTRICAS        │     │         LOGS          │     │        TRACES         │
│  (Agregações numéricas│     │ (Eventos estruturados │     │ (Jornada distribuída  │
│   e tendências temporais)   │  em JSON com contexto)│     │  através dos serviços)│
└───────────────────────┘     └───────────────────────┘     └───────────────────────┘
```

1. **Métricas (O que está acontecendo e em que volume?):** Dados quantitativos agregáveis (contadores, medidores, histogramas de latência). Ideais para alarmes rápidos e painéis de visão geral.
2. **Logs (Por que aconteceu?):** Textos estruturados com metadados contextuais (`session_id`, `user_id`, stack traces) gerados em momentos discretos.
3. **Rastreamento Distribuído / Traces (Onde aconteceu?):** Registro da passagem de uma requisição ponta a ponta através de múltiplos nós e bancos de dados via cabeçalhos de propagação W3C (`traceparent`).

---

## 3. Os 4 Sinais de Ouro (*Golden Signals*) do Google SRE

Todo serviço ou API em produção deve monitorar e exibir em painel central os quatro sinais fundamentais, distinguindo a métrica medida (**SLI**) do objetivo configurado (**SLO**) e dos limiares de alerta:

| Sinal de Ouro | O que Mede | Indicador (SLI) e Exemplos Ilustrativos de Referência | Ação em Caso de Degradação |
| :--- | :--- | :--- | :--- |
| **Latência** | Tempo decorrido para atender requisições com sucesso e com erro (separadamente). | **SLI:** Percentis p95 e p99 de duração.<br>**Exemplo de SLO (API síncrona):** $\le 300\text{ ms}$ (ajustável conforme a natureza do serviço). | Investigar consultas lentas ao banco, contenção de recursos ou latência de integrações externas. |
| **Tráfego** | Volume de demanda imposto ao sistema ao longo do tempo. | **SLI:** Requisições por segundo (RPS), transações por minuto (TPM) ou mensagens consumidas/s. | Acionar escalonamento horizontal ou balanceamento de carga conforme capacidade planejada. |
| **Erros** | Taxa de requisições ou tarefas que falham explicitamente ou violam contrato. | **SLI:** Proporção de respostas HTTP `5xx` (ou falhas de job) sobre o total.<br>**Exemplo de SLO:** $< 0.1\%$ (parametrizável por criticidade). | Disparar alerta operacional proporcional à severidade e ao consumo do orçamento de erro. |
| **Saturação** | Quão próxima da capacidade útil a infraestrutura ou pool de recursos se encontra. | **SLI:** Ocupação de CPU, memória, I/O ou pool de conexões.<br>**Condição saudável:** utilização **abaixo** do limiar configurado (ex.: `< 80%`).<br>**Condição de alerta:** utilização **igual ou superior** ao limiar configurado (ex.: $\ge 80\%$, não sendo 80% um limite universal). | Adicionar capacidade, otimizar consumo ou aplicar limitação preventiva de carga (*load shedding* / *backpressure*). |

---

## 4. Governança de SLI, SLO e Orçamento de Erro (*Error Budget*)

- **SLI (Service Level Indicator):** Mede quantitativamente o comportamento real observado do serviço (ex.: *percentil p95 da latência de resposta* ou *taxa de sucesso de processamento*).
- **SLO (Service Level Objective):** Define o objetivo numérico acordado para um SLI ao longo de uma janela de tempo (ex.: *99.9% das requisições atendidas dentro da meta de latência em 30 dias*).
- **Contextualização por Tipo de Carga:** Os valores de `300 ms`, `0.1%` e `80%` citados neste documento são **exemplos ilustrativos, e não metas universais**. Cada projeto e componente deve calibrar seus próprios SLOs e limiares de saturação de acordo com sua natureza técnica:
  - **APIs Síncronas Interativas:** Exigem metas de latência restritas (tipicamente dezenas ou poucas centenas de milissegundos).
  - **Workers Assíncronos e Filas:** Avaliados prioritariamente por vazão (*throughput*), idade da fila (*queue lag*) e taxa de entrega com sucesso.
  - **Geração de Relatórios e Processamento em Lote (*Batch*):** Possuem janelas de execução de segundos ou minutos, com foco em previsibilidade de término e controle de memória.
  - **Sistemas com Inferência de LLMs / Agentes de IA:** Apresentam latências intrínsecas mais elevadas (segundos ou dezenas de segundos), devendo monitorar métricas específicas como *Time to First Token (TTFT)*, latência total por turno, taxa de falha de provedores e consumo de orçamento de tokens.
- **SLA (Service Level Agreement):** O contrato formal externo firmado com clientes ou usuários, definindo compromissos e consequências em caso de descumprimento.
- **Orçamento de Erro (*Error Budget*):** A margem aceitável de falha complementar ao SLO ($100\% - \text{SLO}$). Se o orçamento de erro do período se esgotar, prioriza-se a estabilização, correção de regressões e confiabilidade antes de novos lançamentos de risco.

---

## 5. Probes de Saúde do Sistema (*Health Checks*)

Para orquestradores de contêineres (Kubernetes, ECS):
1. **Liveness Probe (`/healthz/liveness`):** Verifica se o processo está vivo e não entrou em deadlock. Se falhar, o contêiner é reiniciado.
2. **Readiness Probe (`/healthz/readiness`):** Verifica se o serviço está pronto para receber tráfego real (ex.: conexão com banco estabelecida, migrations finalizadas). Se falhar, o serviço é removido temporariamente do balanceador sem reinicialização.
