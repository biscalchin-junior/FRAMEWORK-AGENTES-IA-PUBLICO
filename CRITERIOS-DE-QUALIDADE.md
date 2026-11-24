# CRITÉRIOS DE QUALIDADE TÉCNICA E ENGENHARIA VERIFICÁVEL

> **Status:** Norma de Aceitação Técnica  
> **Aplicação:** Todas as entregas de código, testes, refatorações e revisões por agentes de IA.

---

## 1. O Princípio da Evidência Empírica

> [!IMPORTANT]
> **Sem Evidência é Hipótese.**  
> Nenhuma entrega de software pode ser considerada pronta apenas porque o agente escreveu o código e presumiu que tudo está em ordem. Toda entrega exige comprovação real e executável de funcionamento.

Critérios mínimos para aceitar qualquer código gerado por IA:
1. **Compilação e Tipagem Estrita:** O código deve passar 100% limpo no verificador de tipos (ex: `pnpm typecheck`, `tsc --noEmit`, `mypy`, `cargo check`), sem erros e sem supressões artificiais (`@ts-ignore` ou `any` generalizado).
2. **Linter e Padrões de Estilo:** O código deve estar formatado e sem violações de lint (ex: `pnpm lint`, `eslint`, `ruff`, `golangci-lint`).
3. **Bateria de Testes Automatizados:** Os testes relevantes devem ser executados no terminal e apresentar resultado verde (*PASS*).
4. **Verificação Visual ou Funcional:** Se a alteração envolve interface de usuário ou endpoints, o agente deve fornecer as rotas e orientações exatas para validação funcional.

---

## 2. A Suíte de Loop Fechado (*Closed-Loop Verification*)

Antes de efetuar qualquer commit ou solicitar homologação humana, o agente deve rodar a sequência integrada de verificação do projeto:

```text
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│ 1. Typecheck    │ ──► │ 2. Lint         │ ──► │ 3. Unit Tests   │ ──► │ 4. Build Test   │
│ (Sem erros TS)  │     │ (Regras código) │     │ (Lógica verde)  │     │ (Sem quebra)    │
└─────────────────┘     └─────────────────┘     └─────────────────┘     └─────────────────┘
```

Se qualquer etapa falhar:
- O agente **não deve** criar o commit.
- O agente deve analisar o log de erro real, corrigir a causa-raiz no código e reiniciar o loop de validação até que 100% das etapas passem.

---

## 3. Diretrizes para Escrita de Testes Automatizados

### 3.1. Pirâmide e Proporcionalidade de Testes
- **Testes Unitários:** Foco em lógica pura, funções utilitárias, regras de cálculo e transformações de dados. Devem ser rápidos e determinísticos.
- **Testes de Integração:** Foco na comunicação entre módulos, rotas de API, persistência com banco de dados e validação de contratos de entrada/saída.
- **Testes de Borda (*Edge Cases*):** Obrigatório testar:
  - Valores nulos, indefinidos, vazios ou strings em branco.
  - Limites numéricos (zero, valores negativos, números muito grandes).
  - Tentativas de acesso não autorizado ou com tenant incorreto.
  - Cenários de falha em serviços externos simulados por mocks.

### 3.2. Qualidade dos Testes
- **Proibição de Testes Falsos-Positivos:** Testes que não possuem asserções reais (`expect(...)`) ou que apenas executam a função sem verificar o estado resultante são proibidos.
- **Mocks Conscientes:** Não mockar a própria regra que está sendo testada. Mockar apenas fronteiras externas de I/O (APIs de terceiros, envio de e-mails, gateways de pagamento).

---

## 4. Padrões de Código e Arquitetura Limpa

### 4.1. Limites Modulares Rígidos (*Zero Cross-Queries*)
- Em arquiteturas modulares ou monolitos bem estruturados, um módulo de negócio **nunca** realiza consultas SQL diretas (`SELECT`, `JOIN`, `UPDATE`) nas tabelas internas de outro módulo.
- A comunicação entre módulos deve ocorrer exclusivamente através de contratos de serviço tipados (interfaces públicas) ou disparo assíncrono de eventos de domínio.

### 4.2. Tratamento Seguro de Erros
- Erros de negócio devem retornar respostas estruturadas e tipadas com códigos de status HTTP semânticos (ex: 400 Bad Request, 401 Unauthorized, 403 Forbidden, 404 Not Found, 422 Unprocessable Entity).
- Erros internos inesperados (500) não devem vazar stack traces detalhados ou dados do banco de dados na resposta para o cliente final. O detalhe técnico deve ser registrado apenas no log do servidor.

### 4.3. Preservação de Documentação e Comentários
- Ao editar arquivos existentes, preserve rigorosamente todos os comentários de cabeçalho, explicações de contexto e docstrings já presentes no código.
- Só adicione comentários no código quando houver justificativa arquitetural ou explicação de uma decisão de negócio não óbvia. Evite comentários redundantes que apenas repetem o que a linha de código faz.
