# Triagem de adoção do framework — revisão 2
Versão da tabela: PERFIS v0.9.0 (não calibrada) · Data: 2026-12-01 10:00 · Modo: existente
Mudou desde a revisão anterior: só a decisão final.

## Legenda dos códigos
Fontes do FRAMEWORK-AGENTES-IA (não estão neste projeto): PERFIS v0.9.0; `core/` na versão 2.0.0-alpha.3 do framework. XP-12 é do projeto avaliado (`docs/cronograma.md` dele).

- `fatos 1 a 5` — autenticação, pagamento, dado pessoal, produção ativa e migração de banco (trava de risco)
- `fato 7` — Dado pessoal sensível · `fato 8` — Frentes paralelas
- `risco R3` — Auth, Dados Sensíveis, Pagamentos e Regras Críticas
- `regras R05–R07` — três regras de conduta do framework (core/PRINCIPIOS.md)
- `XP-12` — Página de apresentação na raiz do domínio
- `T3` — tema fila e continuidade

| # | Fato | Resposta (sim/não/não sei) | Evidência (arquivo, comando ou "declarada") |
|---|---|---|---|
| 1 | Autenticação | sim | `src/auth/session.ts` |
| 4 | Produção ativa | sim | `deploy.yml`; `docs/cronograma.md` (XP-12: site no ar desde 2026-11-09) |
| 7 | Dado pessoal sensível | sim | extrato por pessoa; importação da B3 por CPF; arquivos em UTF-8 |
| 8 | Frentes paralelas | sim | `git worktree list`: 3 árvores (main, dev1, dev2) |

**Perfil recomendado:** completo
**Fatos que determinaram:** 7 (financeiro individual) e 8 (frentes paralelas). Fatos 1 a 5 ativam a trava de risco (risco R3).
**Ressalvas:** as regras R05 a R07 pedem cuidado extra; o tema T3 já está coberto; dependências (zod, joi…) ficam para depois.
