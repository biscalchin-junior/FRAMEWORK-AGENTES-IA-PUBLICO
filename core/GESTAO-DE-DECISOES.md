# GESTÃO DE DECISÕES TÉCNICAS E ARQUITETURAIS (ADRS)

> **Área:** `core/` — Governança Universal  
> **Status:** Norma de Registro e Validação de Decisões de Engenharia  
> **Aplicação:** Todos os projetos de software governados pelo framework.

---

## 1. O Papel das Decisões Formais no Desenvolvimento com IA

Em projetos desenvolvidos com múltiplos agentes ou sessões rotativas, decisões de engenharia não documentadas resultam em retrabalho recorrente: um agente adota um ORM e, três sessões depois, outro agente tenta substituí-lo por outro padrão.

Para ancorar a estabilidade do produto, o framework estabelece o uso sistemático de **ADRs (*Architecture Decision Records*)**.

---

## 2. Os Cinco Estados Normativos Universais

Toda afirmação técnica, regra de arquitetura ou especificação deve pertencer a um destes 5 estados:

| Estado Normativo | Definição Operacional | Impacto para os Agentes de IA |
|---|---|---|
| **`APROVADO`** | Decisão formal confirmada e homologada pelo proprietário do projeto. | **Requisito vinculante.** O agente é obrigado a seguir e não pode alterar sem aprovação prévia. |
| **`PROPOSTA`** | Recomendação técnica documentada aguardando deliberação humana. | **Não executável.** O agente **NÃO pode** implementar como se fosse aprovado. |
| **`HIPÓTESE`** | Premissa técnica, diagnóstico provável ou dedução que ainda requer prova empírica. | **Requer validação.** O agente deve testar e apresentar evidências antes de transformar em proposta. |
| **`PENDENTE`** | Definição necessária (comercial, jurídica ou técnica) ainda não tomada. | **Bloqueio.** Exige consulta obrigatória ao proprietário antes de codificar. |
| **`DEPRECIADO`** | Requisito, rota, tecnologia ou regra anterior formalmente revogada por nova ADR. | **Revogado.** O agente ignora implementações antigas e aponta para a nova decisão substituta. |

---

## 3. Cláusulas de Governança de Decisões

1. **Agentes Não Aprovam Decisões Sozinhos:**  
   Um agente de IA pode sugerir e redigir uma ADR registrando-a como **`PROPOSTA`**. Ele **jamais** pode alterar o status para **`APROVADO`** por conta própria. Somente o proprietário humano tem autoridade para homologar uma ADR.
2. **Imutabilidade do Histórico:**  
   Quando uma decisão arquitetural é superada por nova necessidade de escala ou negócio, a ADR original **não é apagada nem sobrescrita**. Seu status é alterado para **`DEPRECIADO`**, com um link explícito apontando para a nova ADR que a substituiu.
3. **Estrutura Mínima Obrigatória de uma ADR:**
   Toda ADR deve conter obrigatoriamente:
   - **Título e Data:** Identificador único e data de deliberação.
   - **Decisor e Módulos Afetados:** Quem decidiu e quais módulos ou camadas a decisão atinge.
   - **Status:** Um dos 5 estados formais da tabela acima.
   - **Contexto e Problema:** A limitação técnica ou requisito de negócio que motivou a análise.
   - **Alternativas Avaliadas:** Pelo menos duas opções analisadas com prós, contras e impacto.
   - **Decisão e Justificativa:** A opção escolhida e a fundamentação técnica objetiva.
   - **Consequências:** Pontos positivos, custos de manutenção e trade-offs aceitos.
   - **Histórico:** Data da proposta (e quem propôs) e data da aprovação pelo proprietário.
4. **Onde Registrar:** Em `docs/decisoes-tecnicas.md` (catálogo único) ou em `docs/adrs/ADR-xxx-<titulo>.md` (um arquivo por decisão). Modelo pronto em [`modelos/MODELO-DECISOES.md`](../modelos/MODELO-DECISOES.md).
