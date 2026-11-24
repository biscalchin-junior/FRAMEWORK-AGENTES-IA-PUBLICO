# PROCEDIMENTO OPERACIONAL PADRÃO (POP): REVISÃO DE CÓDIGO E ANÁLISE ADVERSARIAL

> **Finalidade:** Estabelecer o protocolo de code review e validação adversarial para código produzido por humanos ou por outros agentes de IA antes da integração à branch principal.  
> **Papel do Revisor:** Engenheiro de Software Sênior e Especialista em Segurança.

---

## 1. O Checklist do Revisor Adversarial

Ao revisar um pull request, branch ou conjunto de commits, o agente revisor não deve apenas conferir se o código compila. Ele deve submeter o código às 5 dimensões de qualidade:

---

## 2. As 5 Dimensões de Verificação

### Dimensão 1: Correção de Negócio e Fidelidade ao Escopo
- [ ] O código implementa exatamente o que foi aprovado no documento de requisitos/PRD?
- [ ] Foram inventadas regras de negócio não especificadas (violação da R01)?
- [ ] O código respeita as regras fundamentais do domínio (ex: dinheiro com precisão fixa, regras de conciliação)?

### Dimensão 2: Segurança, Privacidade e Multi-Tenancy
- [ ] Todas as consultas ao banco incluem a coluna/filtro de tenant (`tenant_id` ou RLS)?
- [ ] Há alguma brecha de IDOR em endpoints que recebem IDs pela rota?
- [ ] Todas as entradas de dados externos são validadas na borda com schemas estritos (Zod, Valibot)?
- [ ] Existe qualquer risco de injeção SQL, XSS ou execução remota de código?
- [ ] Há algum arquivo contendo tokens, senhas ou variáveis de ambiente comitadas?

### Dimensão 3: Robustez, Concorrência e Cenários de Borda
- [ ] Como o código se comporta se o banco de dados falhar ou demorar para responder?
- [ ] Há chaves de idempotência para evitar operações financeiras duplicadas?
- [ ] O código trata valores nulos, arrays vazios, strings em branco e divisões por zero?
- [ ] Operações interdependentes estão envolvidas em transações de banco (*database transactions*)?

### Dimensão 4: Qualidade de Arquitetura e Limites Modulares
- [ ] Foi violado o princípio de *Zero Cross-Queries* (módulo consultando tabelas de outro módulo diretamente)?
- [ ] Foram criadas novas dependências em `package.json` sem justificativa prévia?
- [ ] O código reaproveita utilitários e tipos já existentes na pasta compartilhada?

### Dimensão 5: Evidência de Testes e Documentação
- [ ] Existem testes automatizados cobrindo tanto o caminho feliz quanto cenários de falha?
- [ ] Os testes possuem asserções reais ou são apenas falsos-positivos?
- [ ] A documentação técnica em `docs/` foi atualizada na mesma sessão?

---

## 3. Modelo de Parecer de Code Review

Ao finalizar a revisão, o agente deve emitir o parecer estruturado:

```markdown
# PARECER DE REVISÃO TÉCNICA: [BRANCH OU COMMIT AVALIADO]

- **Resultado Geral:** [APROVADO | APROVADO COM RESSALVAS | REPROVADO]
- **Revisor:** [Agente de IA]

## 1. Resumo da Análise
[Breve avaliação de 2 parágrafos sobre a arquitetura e qualidade da entrega]

## 2. Pontos Fortes Identificados
- [Ponto forte 1]
- [Ponto forte 2]

## 3. Apontamentos e Ajustes Necessários
| ID | Severidade | Arquivo / Linha | Descrição do Problema | Ação Recomendada |
|---|---|---|---|---|
| REV-01 | CRÍTICO | `api/rotas.ts#L42` | Falta verificação de tenant | Adicionar cláusula WHERE tenant_id |
| REV-02 | MÉDIO | `calc.ts#L80` | Risco de divisão por zero | Adicionar verificação if (total === 0) |

## 4. Conclusão e Próximo Passo
[Indicação se o código pode ser integrado ou se requer nova rodada de correções]
```
