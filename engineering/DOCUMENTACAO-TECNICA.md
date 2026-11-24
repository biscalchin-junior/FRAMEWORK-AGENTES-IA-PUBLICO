# Documentação Técnica como Código e Modelagem C4

**Versão:** 2.0.0  
**Área:** Engenharia e Qualidade (`engineering/`)  
**Status:** Vigente  
**Classificação de Risco:** R1/R2  

---

## 1. Princípios de Documentação como Código (*Docs-as-Code*)

A documentação técnica deve viver no mesmo repositório do código-fonte, versionada via Git, revisada através de Pull Requests e mantida sincronizada com cada entrega de software.

Uma documentação desatualizada é mais perigosa do que a ausência de documentação, pois induz desenvolvedores e agentes de IA a cometer erros baseados em premissas falsas.

---

## 2. O Modelo C4 para Visualização Arquitetural

Para representar a arquitetura de forma consistente e com diferentes níveis de abstração, o framework adota o **Modelo C4** (*Context, Containers, Components, Code*):

```
┌────────────────────────────────────────────────────────┐
│                   O MODELO C4 DE ARQUITETURA           │
└───────────────────────────┬────────────────────────────┘
                            │
      ┌──────────────┬──────┴───────┬──────────────┐
      ▼              ▼              ▼              ▼
┌───────────┐  ┌───────────┐  ┌───────────┐  ┌───────────┐
│ Nível 1   │  │ Nível 2   │  │ Nível 3   │  │ Nível 4   │
│ Contexto  │  │ Contêiner │  │Componente │  │  Código   │
└───────────┘  └───────────┘  └───────────┘  └───────────┘
```

1. **Nível 1 — Diagrama de Contexto:** Mostra o sistema como uma caixa preta no centro, seus usuários (atores humanos) e os sistemas externos com os quais interage. Ideal para stakeholders e novos membros da equipe.
2. **Nível 2 — Diagrama de Contêineres:** Decompõe o sistema em suas unidades de execução independentes (ex.: Single Page App em React, API em Node.js, Banco de Dados PostgreSQL, Fila RabbitMQ). Mostra os protocolos de comunicação (HTTPS, gRPC, TCP).
3. **Nível 3 — Diagrama de Componentes:** Decompõe um contêiner específico em seus módulos internos principais (controllers, serviços de domínio, repositórios e adaptadores de integração).
4. **Nível 4 — Diagrama de Código:** Diagramas de classes ou de estados reservados exclusivamente para algoritmos matemáticos complexos ou máquinas de estado intrincadas. Evitar gerar para o sistema inteiro (torna-se obsoleto em dias).

---

## 3. Diagramação Declarativa com Mermaid.js

Todos os diagramas de fluxo e arquitetura devem ser expressos em sintaxe declarativa **Mermaid**, permitindo renderização nativa em plataformas como GitHub, GitLab e IDEs modernas:

```mermaid
flowchart TD
    User([Usuário Final]) -->|HTTPS / JSON| API[Orders API Gateway]
    API -->|Prepared Statements| DB[(PostgreSQL Primary)]
    API -->|Publica Evento| Queue[[RabbitMQ Broker]]
    Queue -->|Consome Evento| Worker[Notification Worker]
    Worker -->|SMTP / TLS| EmailProvider[Provedor de E-mail]
```

---

## 4. Registro de Decisões de Arquitetura (ADR)

Toda decisão técnica com impacto estrutural relevante — especialmente mudanças arquiteturais significativas, escolhas tecnológicas estruturais, modelagem ou alterações críticas de banco de dados e exceções justificadas às regras de governança — deve ser registrada de forma proporcional ao risco em um arquivo ADR dentro da pasta `docs/adr/` (evitando burocracia desnecessária para decisões locais triviais).

- **Limite de Autoridade do Agente:** O agente de IA pode preparar, fundamentar e registrar uma ADR exclusivamente com o status **`PROPOSTA`**. Somente a autoridade humana competente (Proprietário / Decisor) pode homologar a decisão e alterar seu status para **`APROVADO`**.
- Consulte [`core/GESTAO-DE-DECISOES.md`](../core/GESTAO-DE-DECISOES.md) para a governança completa dos 5 estados normativos (`APROVADO`, `PROPOSTA`, `HIPÓTESE`, `PENDENTE`, `DEPRECIADO`).

---

## 5. Prevenção da Proliferação Documental

- **Fonte Única da Verdade:** Nunca duplicar tabelas de parâmetros ou contratos em múltiplos arquivos Markdown. Centralize a definição e utilize referências relativas (links).
- **Extinção de Documentos Provisórios:** Notas de rascunho de sessões passadas devem ser consolidadas na documentação oficial ou expurgadas ao término da etapa.
