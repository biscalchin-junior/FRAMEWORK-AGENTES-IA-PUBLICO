# PROCEDIMENTO OPERACIONAL PADRÃO (POP): PLANEJAMENTO E FATIAMENTO DE ROTEIROS

> **Finalidade:** Estabelecer o método sistemático para planejar funcionalidades complexas, grandes refatorações ou novos módulos, fatiando o trabalho em etapas atômicas independentes.  
> **Quando usar:** Sempre que uma tarefa ultrapassar 1 sessão de trabalho ou envolver mais de 2 camadas do sistema (ex: Banco + API + UI).

---

## 1. Princípios do Planejamento Atômico

1. **Evitar a Sessão Monolítica:** Nunca tente implementar um módulo inteiro do zero em uma única conversa de chat. Isso causa saturação de contexto, alucinações e perda de controle de qualidade.
2. **Definição Prévia de Critério de Pronto (*Definition of Done*):** Cada etapa deve possuir um comando ou teste verificável que prova conclusivamente que a etapa terminou com sucesso.
3. **Alocação Racional de Modelos:** Cada etapa deve indicar o nível do modelo de IA mais adequado para sua execução, preservando cotas de inferência.

---

## 2. Estrutura Canônica do Roteiro (`docs/roteiro-<assunto>.md`)

Antes de iniciar a codificação, o agente deve gerar o arquivo de roteiro seguindo este padrão:

```markdown
# ROTEIRO DE IMPLEMENTAÇÃO: [NOME DA FUNCIONALIDADE / MÓDULO]

- **Branch de Trabalho:** [ex: desenvolvimento ou feature/modulo-x]
- **Objetivo Geral:** [Descrição em 2 frases do resultado final esperado]
- **Documentos de Referência:** [Links para especificações em docs/]
- **Status Geral:** EM ANDAMENTO (0 de N etapas concluídas)

---

## 1. Tabela de Etapas e Alocação de Modelos

| Etapa | Descrição da Etapa | Camadas Afetadas | Modelo Sugerido | Status |
|---|---|---|---|---|
| **Etapa 1** | Schema de Banco de Dados e Migração Drizzle | Database / Schema | Mais capaz (Opus / Pro) | Pendente |
| **Etapa 2** | Regras de Domínio e Contratos de Serviço | Domain / Services | Intermediário (Sonnet / Flash) | Pendente |
| **Etapa 3** | Rotas de API e Validação de Schemas Zod | API / Routes | Intermediário (Sonnet / Flash) | Pendente |
| **Etapa 4** | Componentes de Interface e Integração Frontend | Web / UI | Intermediário (Sonnet / Flash) | Pendente |
| **Etapa 5** | Testes de Integração e Cenários de Borda | Tests | Mais capaz (Opus / Pro) | Pendente |
| **Etapa 6** | Documentação Final e Homologação Visual | Docs / Manual | Leve (Haiku / Flash-Lite) | Pendente |

---

## 2. Detalhamento Etapa por Etapa

### Etapa 1: Schema de Banco de Dados e Migração
- **Escopo Estrito:** Criar tabela `orders` e `order_items` com chaves estrangeiras e índices.
- **Arquivos a Modificar:** `packages/database/schema/orders.ts`, migration SQL.
- **Critério de Pronto:** `pnpm db:generate` roda sem erros e `pnpm typecheck` passa limpo.
- **Comando de Commit:** `feat(db): adiciona schemas de pedidos e itens [OP-10]`

### [Repetir para as demais etapas...]

---

## 3. Seção de Andamento (Atualizada a cada Sessão)
- **Última Etapa Concluída:** Nenhuma
- **Onde Parou:** Setup inicial concluído
- **Próxima Ação:** Executar a Etapa 1
- **Frase de Retomada Pronta:**
  > *"Continue o roteiro docs/roteiro-<assunto>.md: execute a Etapa 1 (Schema de Banco). Leia a seção da Etapa 1 antes de codificar."*
```

---

## 3. Regra de Execução: Uma Etapa por Sessão

Ao trabalhar com este roteiro:
1. O agente lê a etapa atual no roteiro.
2. Executa exclusivamente o escopo daquela etapa.
3. Roda a suíte de loop fechado (typecheck, lint, test).
4. Cria o commit correspondente.
5. Atualiza a tabela do roteiro (marcando a etapa como `Concluída`).
6. Fornece a frase de retomada para a etapa seguinte e encerra a sessão.
