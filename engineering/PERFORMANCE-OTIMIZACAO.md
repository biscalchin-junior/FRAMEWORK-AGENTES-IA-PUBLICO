# Performance, Profiling e Estratégias de Otimização

**Versão:** 2.0.0  
**Área:** Engenharia e Qualidade (`engineering/`)  
**Status:** Vigente  
**Classificação de Risco:** R2/R3  

---

## 1. Princípio da Otimização Baseada em Evidências

> *"A otimização prematura é a raiz de todos os males na programação."* — Donald Knuth

Agentes de IA e engenheiros são terminantemente proibidos de realizar refatorações complexas ou introduzir arquiteturas intrincadas sob a alegação genérica de "performance", a menos que apresentem **medições concretas de gargalo (profiling, benchmarks ou métricas de APM)** comprovando o problema.

O ciclo correto de engenharia de performance é estritamente: **Medir $\rightarrow$ Diagnosticar $\rightarrow$ Otimizar $\rightarrow$ Re-medir**.

---

## 2. Diagnóstico e Resolução de Gargalos em Banco de Dados

Consultas ineficientes ao banco de dados figuram entre as causas mais recorrentes de degradação de performance em sistemas transacionais, devendo qualquer hipótese de gargalo ser confirmada por medição e plano de execução antes da intervenção:

### 2.1 Eliminação do Problema de Consultas N+1
- **O Problema:** Executar 1 consulta para obter uma lista de $N$ registros e, em seguida, disparar mais $N$ consultas individuais em loop para buscar relacionamentos dependentes:
  ```typescript
  // INEFICIENTE: 1 + N consultas ao banco
  const users = await db.query('SELECT * FROM users LIMIT 100');
  for (const user of users) {
    user.orders = await db.query('SELECT * FROM orders WHERE user_id = $1', [user.id]);
  }
  ```
- **A Solução:** Utilizar junções (`JOIN`), busca agrupada com `IN (...)` ou ferramentas de agrupamento em lote (*Batching / DataLoader*):
  ```typescript
  // EFICIENTE: 2 consultas estruturadas em lote
  const users = await db.query('SELECT * FROM users LIMIT 100');
  const userIds = users.map(u => u.id);
  const orders = await db.query('SELECT * FROM orders WHERE user_id = ANY($1)', [userIds]);
  ```

### 2.2 Análise de Planos de Execução (`EXPLAIN ANALYZE`)
- Qualquer consulta apontada como lenta pelo log deve ser inspecionada via `EXPLAIN (ANALYZE, BUFFERS)` para identificar varreduras sequenciais completas (*Seq Scan*) e tempos de filtragem, viabilizando a criação cirúrgica de índices compostos ou parciais.

---

## 3. Estratégias de Caching Distribuído

Ao implementar cache com Redis ou Memcached:

### 3.1 Padrão Cache-Aside (Lazy Loading)
1. A aplicação consulta a chave no cache.
2. Se houver acerto (*Cache Hit*), retorna o dado imediatamente.
3. Se houver falha (*Cache Miss*), busca no banco de dados primário, grava no cache com tempo de vida definido (**TTL**) e retorna a resposta.

### 3.2 Prevenção contra Estouro de Cache (*Cache Stampede*)
- Nunca configurar expirações simultâneas para milhares de chaves populares.
- Utilizar variação aleatória de TTL (*Jitter*) para diluir a renovação no tempo:
  $$\text{TTL}_{\text{efetivo}} = \text{TTL}_{\text{base}} \pm \text{Random}(0, \Delta t)$$
- Utilizar bloqueio distribuído (*Mutex*) para garantir que apenas um worker recalcule o dado expirado enquanto os demais aguardam.

---

## 4. Otimização de Frontend e Core Web Vitals

Para aplicações web voltadas ao usuário final, as métricas do Google **Core Web Vitals** (avaliadas como referência no **percentil 75 — p75** das cargas e interações reais, quando aplicável) orientam a qualidade de experiência:

| Métrica | Meta de Referência (p75) | Técnicas Recomendadas de Otimização |
| :--- | :---: | :--- |
| **LCP (Largest Contentful Paint)** | $\le 2.5\text{ s}$ | Otimização e compressão de imagens (WebP/AVIF), pré-carregamento de recursos críticos e, quando adequado ao contexto do produto (ex.: páginas públicas e de aquisição/SEO), uso de SSR/SSG. |
| **INP (Interaction to Next Paint)** | $\le 200\text{ ms}$ | Fatiamento de tarefas longas de JavaScript na thread principal (*task chunking*), debounce/throttle em entradas intensivas. |
| **CLS (Cumulative Layout Shift)** | $\le 0.1$ | Reserva explícita de dimensões (`width`, `height` ou `aspect-ratio`) para imagens, mídia e contêineres assíncronos antes do carregamento. |

- **Contextualização Arquitetural (SSR/SSG vs CSR):** Renderização no servidor (SSR) e geração estática (SSG) são opções arquiteturais recomendadas conforme o contexto (especialmente para portais públicos, e-commerce e páginas indexáveis), e **não obrigações universais**. Em aplicações internas, ferramentas administrativas e dashboards B2B autenticados de longa duração, a renderização no cliente (**CSR / SPA**) permanece plenamente válida.
