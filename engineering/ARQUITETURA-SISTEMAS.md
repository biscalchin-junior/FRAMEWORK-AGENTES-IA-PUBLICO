# Arquitetura de Sistemas de Software

**Versão:** 2.0.0  
**Área:** Engenharia e Qualidade (`engineering/`)  
**Status:** Vigente  
**Classificação de Risco:** R2/R3  

---

## 1. Princípios Arquiteturais Gerais

A arquitetura de software governa a organização dos componentes fundamentais de um sistema, suas relações mútuas e o ambiente em que operam.

Agentes de IA e equipes de engenharia devem estruturar sistemas aderindo aos seguintes princípios universais:
1. **Separação de Preocupações (*Separation of Concerns*):** Dividir o sistema em camadas bem delimitadas, onde cada camada possui uma única responsabilidade funcional.
2. **Alta Coesão e Baixo Acoplamento:** Módulos devem agrupar comportamentos fortemente correlacionados e minimizar dependências diretas de implementações concretas de outros módulos.
3. **Independência de Frameworks e Infraestrutura:** A lógica de negócio essencial do domínio não deve ser refém de bibliotecas de terceiros, frameworks de UI ou drivers de banco de dados.
4. **Testabilidade Nativamente Viável:** A arquitetura deve permitir testar a regra de negócio sem subir servidores web ou bancos de dados reais.

---

## 2. Padrões Arquiteturais Suportados

O framework não impõe um modelo arquitetural único, mas exige que a escolha seja deliberada e documentada via ADR.

```
       ┌────────────────────────────────────────────────────────┐
       │             CATÁLOGO DE PADRÕES ARQUITETURAIS          │
       └───────────────────────────┬────────────────────────────┘
                                   │
     ┌─────────────────────────────┼────────────────────────────┐
     ▼                             ▼                            ▼
┌──────────────────────┐  ┌───────────────────────┐   ┌───────────────────────┐
│  Monólito Modular    │  │ Hexagonal / Clean     │   │ Event-Driven /        │
│  (Modular Monolith)  │  │ (Ports & Adapters)    │   │ Microservices         │
└──────────────────────┘  └───────────────────────┘   └───────────────────────┘
```

### 2.1 Monólito Modular (*Modular Monolith*)
- **Quando usar (Contextualização Inicial):** Opção inicial frequentemente adequada, conforme a complexidade do domínio, estrutura da equipe, requisitos operacionais e necessidades de escalabilidade — sendo recomendada em cenários onde se deseja isolamento lógico de módulos sem incorrer prematuramente nos custos de rede e coordenação de sistemas distribuídos, sem estabelecer superioridade universal sobre outros padrões.
- **Estrutura:** Código unificado em um único repositório e unidade de deploy, mas com fronteiras de módulos claramente delimitadas via namespaces ou pacotes internos (ex.: `modules/billing`, `modules/identity`, `modules/catalog`).
- **Fronteiras de Módulo, Escrita e Leitura (*Read Models*):**
  - **Propriedade Exclusiva de Escrita:** A mutação de dados (`INSERT`, `UPDATE`, `DELETE`) e a garantia das invariantes de domínio pertencem exclusivamente ao módulo responsável. É proibida a escrita direta em tabelas internas de outro módulo sem contrato e autorização arquitetural explícitos.
  - **Comunicação e Consultas (*Read Models*):** A interação de negócio entre módulos ocorre via interfaces públicas declaradas, contratos explícitos e controle de dependências. Entretanto, para evitar dogmas que induzam consultas N+1 ou junções complexas e ineficientes em memória na aplicação, **são permitidos *Read Models* (CQRS), *Views* contratadas e consultas de leitura *cross-module* documentadas**, desde que tecnicamente justificadas, regidas por contratos claros de leitura, governança de acesso e cobertas por testes automatizados.

### 2.2 Arquitetura Hexagonal (*Ports & Adapters*) / Clean Architecture
- **Quando usar:** Sistemas de complexidade de negócio média a alta, onde a lógica de domínio deve ser preservada contra mudanças constantes de infraestrutura ou provedores externos (ex.: gateways de pagamento, APIs bancárias, multi-bancos).
- **Camadas Estruturais:**
  - **Domínio / Entidades:** Regras puras de negócio, livres de anotações de ORM ou bibliotecas de transporte.
  - **Casos de Uso / Aplicação:** Orquestração de fluxos (ex.: `CreateOrderUseCase`), definindo **Portas de Entrada** (*Input Ports*) e **Portas de Saída** (*Output Ports/Interfaces*).
  - **Adaptadores / Infraestrutura:** Implementação concreta das portas (ex.: `PostgresOrderRepository` implementa `OrderRepositoryPort`; `StripePaymentAdapter` implementa `PaymentGatewayPort`).

### 2.3 Arquitetura Orientada a Eventos (*Event-Driven Architecture*)
- **Quando usar:** Processamento assíncrono de alto volume, integrações desacopladas, pipelines de dados ou requisitos de consistência eventual.
- **Regras:**
  - Garantir idempotência no processamento de eventos pelos consumidores (*Consumers*).
  - Versionar o payload de eventos (`order.created.v1`, `order.created.v2`).
  - Utilizar Dead-Letter Queues (DLQ) para mensagens com falha persistente.

---

## 3. Diretrizes para Decisão Arquitetural

1. **Evitar a Prematuridade de Microsserviços:** É terminantemente desaconselhado iniciar um projeto como dezenas de microsserviços distribuídos sem justificativa inequívoca de escala de equipes ou independência de deploy. A complexidade de rede, transações distribuídas e observabilidade supera frequentemente os benefícios iniciais.
2. **Defesa do Modelo de Dados e Governança de Leitura:** Se dois módulos compartilham o mesmo banco de dados, as tabelas e esquemas devem manter propriedade clara por módulo (via schema ou prefixo), garantindo exclusividade de escrita ao módulo dono e disciplinando leituras *cross-module* por meio de contratos explícitos (*Read Models* ou *Views* documentadas).
3. **Registro Formal via ADR:** Toda transição arquitetural estrutural (ex.: de Monólito Modular para Microsserviços, ou adoção de Event Sourcing) exige registro de ADR (preparada como `PROPOSTA` pelo agente e homologada como `APROVADO` pelo proprietário humano, conforme [`core/GESTAO-DE-DECISOES.md`](../core/GESTAO-DE-DECISOES.md)).
