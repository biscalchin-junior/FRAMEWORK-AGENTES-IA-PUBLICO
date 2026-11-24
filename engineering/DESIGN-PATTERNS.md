# Padrões de Projeto (Design Patterns) e Catálogo de Anti-Patterns

**Versão:** 2.0.0  
**Área:** Engenharia e Qualidade (`engineering/`)  
**Status:** Vigente  
**Classificação de Risco:** R2  

---

## 1. Princípios de Aplicação de Padrões

Design Patterns são soluções comprovadas para problemas recorrentes de projeto de software. Eles não devem ser aplicados como dogmas ou rituais, mas como vocabulário comum de arquitetura entre engenheiros e agentes de IA.

> **Regra Fundamental:** Um padrão de projeto deve ser adotado para resolver um problema concreto existente de acoplamento ou manutenibilidade, nunca por mera exibição de sofisticação técnica.

---

## 2. Padrões de Projeto Recomendados

### 2.1 Padrões Criacionais

| Padrão | Cenário de Aplicação | Exemplo no Framework |
| :--- | :--- | :--- |
| **Builder** | Construção de objetos complexos com muitos parâmetros opcionais ou validações passo a passo. | Construção de payloads de requisição de autorização, queries dinâmicas estruturadas ou entidades ricas de domínio. |
| **Factory Method** | Criação de instâncias derivadas onde o chamador não deve acoplar-se à classe concreta. | Inicialização de adaptadores de ferramentas de IA (`createAdapter("claude-code")`) ou drivers de banco de dados. |
| **Dependency Injection** | Fornecimento de dependências externas para objetos a partir de um injetor central. | Injeção de repositórios e serviços de mensageria em casos de uso de aplicação via construtor. |

### 2.2 Padrões Estruturais

| Padrão | Cenário de Aplicação | Exemplo no Framework |
| :--- | :--- | :--- |
| **Adapter (Portas e Adaptadores)** | Compatibilização de interfaces incompatíveis ou isolamento de bibliotecas externas. | Encapsulamento de APIs externas (ex.: Stripe, Twilio, OpenAI SDK) para que o domínio consuma apenas a interface interna neutra. |
| **Decorator / Wrapper** | Adição dinâmica de responsabilidades transversais sem alterar a classe original. | Wrappers de execução para injeção de logging estruturado, contadores de métricas de telemetria ou caching de consultas. |
| **Facade** | Fornecimento de uma interface simplificada para um subsistema complexo ou conjunto de bibliotecas. | Ponto de entrada unificado para rotinas de exportação de relatórios que coordenam geração de PDF, compressão e upload em S3. |

### 2.3 Padrões Comportamentais

| Padrão | Cenário de Aplicação | Exemplo no Framework |
| :--- | :--- | :--- |
| **Strategy** | Algoritmos intercambiáveis selecionados em tempo de execução com base no contexto. | Seleção de provedores de autenticação (OAuth2, LDAP, Local) ou cálculo de frete por transportadora. |
| **Observer / Pub-Sub** | Comunicação desacoplada 1-para-N para reagir a mudanças de estado de domínio. | Emissão de eventos de domínio (ex.: `OrderCreatedEvent`) consumidos assincronamente por serviços de faturamento e e-mail. |
| **Chain of Responsibility** | Encadear manipuladores sequenciais onde qualquer um pode processar ou rejeitar a requisição. | Middlewares de autenticação, rate limiting e sanitização em servidores web e controllers. |

---

## 3. Catálogo de Anti-Patterns Proibidos

Agentes de IA devem identificar e rejeitar ativamente os seguintes anti-patterns:

```
┌─────────────────────────────────────────────────────────────┐
│                 CATÁLOGO DE ANTI-PATTERNS                   │
└──────────────────────────────┬──────────────────────────────┘
                               │
   ┌────────────────┬──────────┴─────┬────────────────┐
   ▼                ▼                ▼                ▼
┌─────────────┐ ┌──────────────┐ ┌───────────────┐ ┌────────────────┐
│ God Object  │ │ Primitive    │ │ Shotgun       │ │ Cargo Cult     │
│  / Blob     │ │ Obsession    │ │ Surgery       │ │ Programming    │
└─────────────┘ └──────────────┘ └───────────────┘ └────────────────┘
```

1. **God Object / Blob (Objeto Onipotente):**
   - *Problema:* Uma única classe ou arquivo centralizando centenas de responsabilidades operacionais (ex.: `SystemManager`, `Utils.ts` com 3.000 linhas).
   - *Mitigação:* Fatiar em componentes coesos orientados a domínios específicos.
2. **Primitive Obsession (Obsessão por Tipos Primitivos em Regras Críticas):**
   - *Problema:* Utilizar strings ou números brutos sem invariantes encapsuladas para representar conceitos complexos de domínio (ex.: manipular cálculos monetários com `number` de ponto flutuante ou passar `cpf: string` sem validação em múltiplos serviços).
   - *Mitigação Proporcional:* Adotar Objetos de Valor (*Value Objects* como `Money`, `CPF`, `EmailAddress`) quando houver invariantes e regras de domínio que justifiquem o encapsulamento. Em DTOs de borda, filtros de consulta simples, componentes de interface e fluxos CRUD diretos, o uso de tipos primitivos validados por schemas tipados (ex.: Zod, Pydantic) é perfeitamente adequado e evita abstrações desnecessárias.
3. **Shotgun Surgery (Cirurgia por Escopeta):**
   - *Problema:* Uma pequena mudança em uma regra de negócio força alterações manuais em dezenas de arquivos espalhados pelo repositório.
   - *Mitigação:* Centralizar a regra dispersa em um único módulo coeso.
4. **Cargo Cult Programming (Programação por Imitação Cega):**
   - *Problema:* Copiar trechos de código, anotações ou camadas arquiteturais da internet ou de outros projetos sem entender por que são necessários no projeto atual.
   - *Mitigação:* Cada linha gerada pelo agente deve ter justificativa técnica auditável e mensurável.
