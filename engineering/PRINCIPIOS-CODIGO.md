# Princípios Fundamentais de Código Limpo e Engenharia

**Versão:** 2.0.0  
**Área:** Engenharia e Qualidade (`engineering/`)  
**Status:** Vigente  
**Classificação de Risco:** R1/R2  

---

## 1. Postura de Engenharia de Código

O código-fonte é lido dez vezes mais frequentemente do que é escrito. Agentes de IA e desenvolvedores devem priorizar a **clareza cognitiva, a previsibilidade e a manutenibilidade** em detrimento de construções excessivamente compactas ou "inteligentes".

O código ideal deve ser tão legível que suas intenções e tratamentos de erro sejam imediatamente evidentes para qualquer engenheiro sênior.

---

## 2. Princípios SOLID Aplicados com Pragmatismo

| Princípio | Significado Prático | Aplicação Correta | Erro Comum a Evitar |
| :--- | :--- | :--- | :--- |
| **S — Single Responsibility** | Um módulo/classe/função deve ter um único motivo para mudar. | Separar parsing de payload, regras de negócio de domínio e persistência em banco. | Controladores HTTP ("God Controllers") que validam campos, calculam impostos e executam SQL na mesma função. |
| **O — Open/Closed** | Entidades abertas para extensão, fechadas para modificação direta. | Utilizar polimorfismo ou injeção de estratégias para novos comportamentos (ex.: novos gateways de pagamento). | Cadeias gigantes de `if/else` ou `switch` modificadas a cada nova regra de negócio. |
| **L — Liskov Substitution** | Subtipos devem ser substituíveis por seus tipos base sem quebrar o sistema. | Implementações de interfaces devem honrar os contratos e exceções esperados pelo consumidor. | Subclasses que lançam `NotImplementedError` para métodos da classe mãe. |
| **I — Interface Segregation** | Clientes não devem ser forçados a depender de métodos que não utilizam. | Definir interfaces pequenas e granulares (ex.: `CanRead`, `CanWrite`, em vez de `DoEverythingService`). | Interfaces monolíticas com dezenas de métodos onde a maioria é mockada vazia em testes. |
| **D — Dependency Inversion** | Módulos de alto nível não devem depender de módulos de baixo nível; ambos dependem de abstrações. | Regras de negócio dependem de interfaces (`UserRepositoryPort`), que são implementadas pela camada de infra. | Instanciar conexões reais de banco ou clientes de API diretamente dentro de entidades de domínio via `new`. |

---

## 3. Diretrizes de Simplicidade e Pragmatismo

### 3.1 KISS (Keep It Simple, Stupid)
- A solução mais simples que resolve o problema completamente e de forma segura é sempre superior a uma arquitetura genérica com camadas redundantes.
- Evitar criar padrões de fábrica abstratos para classes que só possuem uma única implementação concreta.

### 3.2 YAGNI (You Aren't Gonna Need It)
- Não implementar funcionalidades, parâmetros ou flexibilidades "para o futuro" sem um requisito formal aprovado.
- Adicionar complexidade apenas quando a necessidade real emergir.

### 3.3 DRY vs AHA (Avoid Hasty Abstractions)
- **Não se Repita (DRY):** Aplicar para conhecimento de negócio e regras críticas de domínio (ex.: regras de cálculo fiscal ou validação de CPF).
- **Evitar Abstrações Precipitadas (AHA):** A duplicação acidental de código simples é muito mais barata do que uma abstração errada. Duas funções semelhantes não devem ser fundidas se mudam por motivos de negócio distintos.

### 3.4 Regra do Escoteiro (*Boy Scout Rule*) Subordinada ao Controle de Escopo (`R07` / FIFO)
- **Atuação Restrita ao Trecho Autorizado:** Ao modificar um bloco, função ou trecho de código diretamente envolvido na tarefa aprovada, mantenha-o limpo (corrigindo deslizes imediatos de tipagem ou nomenclatura naquele mesmo bloco).
- **Subordinação Estrita à Regra `R07` ([`core/PRINCIPIOS.md`](../core/PRINCIPIOS.md)):** A *Boy Scout Rule* **jamais confere autorização implícita para ampliar o escopo da tarefa**. Melhorias em funções adjacentes, refatorações oportunistas e remoção de código aparentemente morto fora do bloco diretamente autorizado devem ser obrigatoriamente registradas na fila de pendências/backlog (**FIFO**), nunca executadas de surpresa no mesmo PR.

---

## 4. Convenções de Nomenclatura e Prevenção de Efeitos Colaterais

1. **Nomes Intencionais:**
   - Variáveis e funções devem expressar claramente o que fazem e retornam: `calculateMonthlyInterestRate()` em vez de `calc()`; `isSubscriptionActive` em vez de `flag`.
   - Evitar abreviações crípticas (`usr`, `ctx_b`, `arr_tmp`).
2. **Funções Puras e Previsibilidade:**
   - Funções que calculam valores não devem alterar silenciosamente estados globais ou objetos passados por parâmetro.
   - Separar comandos (que alteram estado) de consultas (que retornam dados sem efeitos colaterais — *Command Query Separation*).
3. **Imutabilidade por Padrão:**
   - Em JavaScript/TypeScript: preferir `const` a `let`; evitar `var`. Utilizar métodos imutáveis de array (`map`, `filter`, `reduce`) em vez de mutações diretas em loops imperativos.
   - Em Python/outras linguagens: priorizar dataclasses congeladas (`frozen=True`) para objetos de valor (*Value Objects*).
4. **Valores Monetários sem Ponto Flutuante:**
   - Nunca usar `float`/`double` binário para dinheiro. Usar inteiros em centavos ou tipos decimais de precisão fixa (`numeric`/`decimal`).
   - Ações financeiras críticas (pagamentos, transferências, estornos, emissão de notas) exigem chave de idempotência ([`TRATAMENTO-ERROS.md`](./TRATAMENTO-ERROS.md)).
5. **Preservação de Comentários:**
   - Ao editar arquivos existentes, preserve comentários de cabeçalho, explicações de contexto e docstrings já presentes.
   - Só adicione comentário quando houver decisão de negócio ou arquitetural não óbvia; evite comentários que apenas repetem o que a linha faz.
