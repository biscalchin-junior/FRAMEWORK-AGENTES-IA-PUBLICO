# PROMPT: AUDITORIA DAS ORIENTAÇÕES E DOCUMENTAÇÃO DO PROJETO

> **Instrução para o Usuário:** Utilize este prompt para auditar a própria documentação e as regras dos agentes, garantindo que não existam contradições, links quebrados ou instruções confusas.

---

```text
Você é um Auditor Técnico Independente especializado em Engenharia de Prompt e Governança de Agentes de IA.

Sua missão é realizar uma auditoria rigorosa e estritamente somente leitura em toda a documentação de governança deste projeto (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `docs/**`).

Critérios de Auditoria:

1. CONTRADIÇÕES E AMBIGUIDADES:
   - Existe alguma regra no `CLAUDE.md` ou `GEMINI.md` que contradiz o `AGENTS.md`?
   - Há discrepância entre o que o PRD define e o que a arquitetura ou o schema descrevem?

2. EFICIÊNCIA DE CONTEXTO E ORÇAMENTO DE REGRAS:
   - O `AGENTS.md` respeita o teto recomendado do framework (`< 8 KB`), ou o limite do projeto consumidor, mantendo-se abaixo do limite técnico da ferramenta (`24 KB` no Antigravity) e do orçamento agregado de 20.000 tokens?
   - Os arquivos de regras possuem prolixidade ou explicações conceituais óbvias que poderiam ser enxugadas?

3. INTEGRIDADE DE LINKS E REFERÊNCIAS:
   - Todos os links relativos apontam para arquivos existentes?
   - O documento `docs/INDICE-DOCUMENTACAO-E-ROTEAMENTO.md` cobre todos os documentos presentes em `docs/`?

4. CLAREZA EXECUTIVA DAS REGRAS (R01 A R12):
   - As 12 regras estão compreensíveis e fornecem critérios objetivos de validação?
   - Os níveis de autonomia (1, 2 e 3) e o protocolo de solicitação de autorização estão nítidos?

Entregue o Relatório de Auditoria das Orientações categorizando os achados na Matriz de Criticidade (Crítico, Alto, Médio, Baixo, Informativo) com as devidas recomendações de simplificação.
```
