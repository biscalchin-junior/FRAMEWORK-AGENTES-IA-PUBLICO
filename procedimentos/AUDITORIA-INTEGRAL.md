# PROCEDIMENTO OPERACIONAL PADRÃO (POP): AUDITORIA INTEGRAL SOMENTE LEITURA

> **Finalidade:** Executar uma auditoria profunda, independente e estritamente somente leitura em um módulo, rota, documento ou em todo o repositório.  
> **Modo Operacional:** **100% Somente Leitura.** É terminantemente proibido alterar qualquer arquivo de código ou documentação durante a execução deste procedimento.

---

## 1. As 5 Etapas da Auditoria Integral

```text
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│ 1. Reconhecer   │ ──► │ 2. Consistência │ ──► │ 3. Arquitetura  │
│    Escopo       │     │    Documental   │     │    e Código     │
└─────────────────┘     └─────────────────┘     └─────────────────┘
         │
         ▼
┌─────────────────┐     ┌─────────────────┐
│ 4. Segurança e  │ ──► │ 5. Regras de    │ ──► Emissão do Relatório
│    Isolamento   │     │    Negócio      │     Final Estruturado
└─────────────────┘     └─────────────────┘
```

---

## 2. Passo a Passo de Execução

### Etapa 1: Reconhecimento e Alinhamento de Escopo
1. Identificar o objeto da auditoria (ex: módulo de pagamentos, schema do banco, projeto inteiro).
2. Localizar no índice de documentação (`docs/INDICE-DOCUMENTACAO-E-ROTEAMENTO.md`) as especificações aprovadas daquele assunto.
3. Declarar as limitações da análise: quais servidores, bancos remotos ou chaves externas não estão acessíveis no ambiente local.

### Etapa 2: Auditoria de Consistência Documental
1. Cruzar o PRD de produto com a arquitetura técnica e com as referências de API.
2. Caçar divergências conceituais:
   - A API expõe campos que não constam no modelo de dados?
   - O PRD promete um comportamento que não foi desenhado na arquitetura?
   - Há parâmetros comerciais desatualizados ou textos contraditórios?

### Etapa 3: Auditoria Técnica e Arquitetural
1. **Limites Modulares:** Verificar se há queries diretas entre tabelas de módulos diferentes (*Zero Cross-Queries*).
2. **Qualidade de Tipos:** Verificar se há uso indiscriminado de `any` ou supressões artificiais de linter.
3. **Acoplamento:** Avaliar se a separação entre UI, rotas, lógica de domínio e banco está sendo respeitada.

### Etapa 4: Auditoria de Segurança e Isolamento de Dados
1. **Escopo de Tenant:** Verificar se toda query faz a conferência obrigatória de isolamento de tenant/organização/usuário.
2. **Credenciais e Segredos:** Fazer varredura no repositório procurando por chaves, tokens ou arquivos `.env` commitados.
3. **Validação de Entrada:** Verificar se todos os endpoints validam payloads na borda contra injeções.

### Etapa 5: Auditoria de Negócio e Integridade Transacional
1. Conferir cálculos numéricos críticos (precisão decimal em finanças, comissões, estoques).
2. Validar se operações interdependentes utilizam transações de banco atômicas.
3. Validar se webhooks e chamadas a serviços externos possuem chaves de idempotência.

---

## 3. Emissão do Relatório Final

Ao término da Etapa 5, o auditor consolida seus achados utilizando a **Matriz Universal de Severidade** (Crítico, Alto, Médio, Baixo, Informativo) no modelo canônico definido em [`MODELO-DE-AUDITORIA.md`](../MODELO-DE-AUDITORIA.md).

O relatório deve terminar com o **Plano de Ação Priorizado** e aguardar a deliberação do proprietário antes de qualquer iniciativa de correção.
