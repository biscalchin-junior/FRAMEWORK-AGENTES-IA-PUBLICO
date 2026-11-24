# ÍNDICE DE PENDÊNCIAS E TEMAS EM ABERTO

> **Finalidade:** Servir como índice central das pendências ativas do projeto.  
> **Regra de Economia de Tokens:** Não descreva centenas de linhas de pendências neste arquivo. Ele é apenas um **índice de roteamento**. Cada tema possui seu arquivo próprio em `docs/temas/<tema>.md`.

---

## 1. Tabela de Temas e Pendências Ativas

| Tema / Assunto | Descrição Geral | Arquivo de Detalhamento | Pendências Abertas |
|---|---|---|---|
| **Autenticação e Usuários** | Sessões, tokens, perfis e permissões | `docs/temas/autenticacao.md` | 1 pendência |
| **Banco de Dados e Schemas** | Índices, chaves e otimizações de query | `docs/temas/banco-de-dados.md` | 2 pendências |
| **Cobrança e Assinaturas** | Gateway, webhooks, dunning e notas | `docs/temas/faturamento.md` | 3 pendências |
| **Interface e Usabilidade** | Responsividade mobile e temas escuro/claro | `docs/temas/frontend-ux.md` | 1 pendência |
| **Infraestrutura e Deploy** | Contêineres, SSL e pipelines de CI/CD | `docs/temas/infraestrutura.md` | 0 pendências |

---

## 2. Como Trabalhar com Pendências

1. Quando o usuário mencionar um assunto específico, o agente abre **apenas** o documento correspondente em `docs/temas/<tema>.md`.
2. Item concluído sai de "Pendências Abertas" e ganha uma linha datada na seção "Histórico de Concluídos" do tema.
3. Itens novos sugeridos no meio do desenvolvimento são anotados como pendências no arquivo do tema, sem interrupção da tarefa em andamento.
