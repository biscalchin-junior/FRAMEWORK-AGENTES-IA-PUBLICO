# Estratégia de Testes Automatizados e Qualidade Contínua

**Versão:** 2.0.0  
**Área:** Engenharia e Qualidade (`engineering/`)  
**Status:** Vigente  
**Classificação de Risco:** R2/R3/R4  

---

## 1. Princípios da Pirâmide de Testes

A confiança na evolução contínua de um sistema depende de uma esteira de testes automatizada, determinística e veloz.

Agentes de IA e engenheiros devem orientar-se pelo conceito da **Pirâmide de Testes**, evitando o anti-pattern do "cone de sorvete" (onde há poucos testes rápidos de base e excesso de testes de interface lentos e frágeis). Os percentuais exibidos no diagrama abaixo representam uma **ilustração didática clássica, e não uma distribuição obrigatória universal**:

```text
         ▲
        / \
       /   \        1. Testes Ponta a Ponta (E2E) / Smoke Tests [Ilustrativo: ~5% a 10%]
      / E2E \       (Jornadas críticas do usuário real; maior custo e tempo de execução)
     /───────\
    /         \     2. Testes de Integração e Contrato [Ilustrativo: ~20% a 30%]
   / Integração\    (Controllers, persistência real, mensageria e contratos de API)
  /─────────────\
 /               \  3. Testes Unitários de Domínio [Ilustrativo: ~60% a 70%]
/    Unitários    \ (Casos de uso puros, cálculos, invariantes; execução em milissegundos)
└─────────────────┘
```

- **Adaptação ao Contexto:** A proporção efetiva entre testes unitários, de integração e E2E varia conforme a arquitetura e a natureza do sistema (por exemplo, módulos com regras algorítmicas densas concentram mais testes unitários, enquanto microsserviços de integração ou *gateways* exigem maior peso relativo em testes de contrato e integração), devendo sempre obedecer à proporcionalidade de risco da Seção 2.

---

## 2. Requisitos de Testes por Matriz de Risco Operacional

O nível de profundidade, o ferramental e a cobertura de testes devem ser proporcionais à classificação de risco ([`core/CLASSIFICACAO-DE-RISCO.md`](../core/CLASSIFICACAO-DE-RISCO.md)) e à natureza do componente alterado:

| Nível de Risco | Tipos de Verificação e Testes Aplicáveis | Baseline Configurável de Cobertura | Ambiente de Execução |
| :--- | :--- | :---: | :--- |
| **R0** (Somente Leitura / Diagnóstico) | Inspeção passiva, verificação de evidências empíricas (`R03`) e respeito ao escopo. Não exige compilação nem execução de suíte de testes de código. | N/A | Sandbox local do agente. |
| **R1** (Documentação e Baixo Impacto) | Verificação compatível com o artefato: checagem de links e formatação em Markdown; linters e compilação estrita apenas quando houver código/configuração tipada alterada. | N/A | Sandbox local do agente. |
| **R2** (Lógica Comum de Aplicação) | Testes unitários para regras de negócio e testes de integração da camada afetada (ex.: controllers/serviços). | Baseline de referência: $\ge 80\%$ de branches nas regras alteradas (configurável por perfil). | Sandbox local / Pipeline CI. |
| **R3** (Autenticação, Dados Críticos e APIs) | Testes unitários + Testes de autorização (cenários negativos/anti-BOLA) + Integração com persistência real (ex.: *Testcontainers*, quando a alteração envolver banco ou serviço externo compatível) + *Mutation testing* recomendado/exigido em regras críticas. | Baseline de referência: $\ge 90\%$ de branches + Casos de borda e rejeição de entradas inválidas. | Pipeline CI isolado / Ambiente com suporte. |
| **R4** (Infra, Pagamentos e Produção) | Todos os aplicáveis anteriores + Testes ponta a ponta (E2E) + Ensaio de reversão (*Rollback/Recovery Drill*) + *Mutation testing* em componentes críticos de negócio e segurança. | Baseline de referência: $100\%$ das rotas e fluxos críticos cobertos + Simulação de falha de dependências. | Ambiente de Staging espelhado. |

> **Diretrizes de Interpretação e Proporcionalidade:**
> - **Cobertura Não Equivale a Qualidade:** Alta porcentagem de cobertura de linhas ou branches não garante a suficiência nem a eficácia dos testes. Testes sem asserções significativas sobre invariantes de negócio são inválidos.
> - **Baselines Configuráveis:** Os percentuais de cobertura ($\ge 80\%$, $\ge 90\%$, $100\%$) e de *mutation score* ($\ge 80\%$) constituem **parâmetros de referência (*baselines*)**, podendo ser ajustados conforme o perfil do projeto (`profiles/`) e o estágio do sistema.
> - **Uso Condicional de Contêineres (*Testcontainers*):** A exigência de *Testcontainers* aplica-se exclusivamente a alterações que envolvam persistência em banco de dados ou integração externa que se beneficie de contêineres efêmeros. Não se exige Docker em tarefas puramente em memória ou sem dependência de contêineres. Caso o ambiente de execução não disponha de runtime de contêineres, o agente deve registrar a limitação com transparência (`R11` de [`core/PRINCIPIOS.md`](../core/PRINCIPIOS.md)).

---

## 3. Diretrizes de Implementação de Testes

### 3.1 Padrão Triplo AAA (Arrange, Act, Assert)
Todo teste automatizado deve ser estruturado de forma inequívoca em três blocos bem delineados:
```typescript
it('deve calcular o total do pedido com desconto progressivo aplicado', () => {
  // 1. Arrange (Preparação de dados e mocks)
  const cart = new ShoppingCart();
  cart.addItem(new Product('PROD-01', Money.fromBRL(100)), 5);

  // 2. Act (Execução do comportamento sob teste)
  const order = cart.checkout(DiscountPolicy.PROGRESSIVE);

  // 3. Assert (Verificação rigorosa das expectativas)
  expect(order.totalAmount.equals(Money.fromBRL(450))).toBe(true);
  expect(order.appliedDiscountRate).toBe(0.10);
});
```

### 3.2 Isolamento e Determinismo
- **Sem Dependência de Ordem:** Nenhum teste pode depender do estado deixado por um teste anterior. Cada execução deve ser atômica e autossuficiente.
- **Sem Esperas Artificiais (*Sleeps*):** É expressamente proibido usar `sleep(5000)` para aguardar operações assíncronas. Utilizar mecanismos determinísticos de polling com timeout (ex.: `waitFor()`).
- **Eliminação de Testes Intermitentes (*Flaky Tests*):** Testes que falham aleatoriamente sem alteração de código devem ser imediatamente colocados em quarentena, diagnosticados e corrigidos como prioridade alta.

### 3.3 Casos de Borda Obrigatórios
Além do caminho feliz, os testes de regra de negócio devem cobrir:
- Valores nulos, indefinidos, vazios ou strings em branco.
- Limites numéricos (zero, valores negativos, números muito grandes).
- Tentativas de acesso não autorizado ou com tenant incorreto.
- Falhas de serviços externos, simuladas por mocks.

### 3.4 Testes que Provam Algo
- **Proibição de Falsos Positivos:** Teste sem asserção real (`expect(...)`) ou que só executa a função sem verificar o estado resultante é proibido.
- **Mocks Conscientes:** Nunca mockar a própria regra sob teste. Mockar apenas fronteiras externas de I/O (APIs de terceiros, envio de e-mails, gateways de pagamento).

### 3.5 Loop Fechado Antes do Commit
Antes de qualquer commit ou pedido de homologação, o agente roda a sequência de verificação do projeto: **typecheck → lint → testes → build**. Se qualquer etapa falhar, **não há commit**: o agente lê o log real, corrige a causa-raiz e reinicia o loop até tudo passar. Supressões artificiais (`@ts-ignore`, `any` generalizado, `eslint-disable` sem justificativa, `--no-verify`) não contam como aprovação. Se a alteração envolve interface ou endpoint, o agente informa as rotas e os passos exatos para o usuário fazer a conferência visual ou funcional.

---

## 4. Testes de Mutação (*Mutation Testing*)

Para avaliar a eficácia real da suíte de testes — verificando se os testes efetivamente detectam alterações lógicas em vez de apenas exercitar linhas de código:
- **Critério de Aplicação (R3 e R4):** O teste de mutação (ex.: Stryker para TypeScript/Node, Mutmut para Python) é definido como técnica recomendada ou exigida conforme a criticidade, o perfil do projeto e a natureza do componente em níveis **R3 e R4**, com atenção especial a **cálculos financeiros, controle de autorização, segurança e regras de negócio críticas**.
- **Mecanismo de Verificação:** Um teste demonstra robustez quando falha ("mata o mutante") ao se inverter propositadamente um operador lógico, aritmético ou condicional no código de produção.
- **Baseline Configurável:** A meta de referência recomendada para componentes críticos submetidos a mutação é um **Score de Mutação $\ge 80\%$**, parametrizável conforme o perfil do projeto.
