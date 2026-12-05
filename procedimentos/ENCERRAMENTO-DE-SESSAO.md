# PROCEDIMENTO OPERACIONAL PADRÃO (POP): ENCERRAMENTO DE SESSÃO

> **Finalidade:** Padronizar o ritual de fechamento de cada turno ou bloco de trabalho de um agente de IA, garantindo que o repositório fique limpo, testado e pronto para a próxima sessão.  
> **Aplicação:** Obrigatório ao final de qualquer interação relevante antes de fechar o chat ou dar `/clear`.

---

## 1. Checklist Pré-Encerramento (5 Minutos Finais)

Antes de emitir sua resposta final e dar por encerrada a sessão, o agente deve executar mentalmente e no terminal o seguinte checklist:

1. **Árvore de Trabalho do Git:**
   - Rodar `git status`.
   - Garantir que não há arquivos temporários, logs soltos ou arquivos sensíveis esquecidos na raiz.
   - Garantir que os arquivos modificados pertencem estritamente à tarefa autorizada.
2. **Loop Fechado de Verificação:**
   - O código foi testado no terminal?
   - O `typecheck` e os testes unitários passaram?
3. **Commit Semântico:**
   - O commit da etapa foi criado com mensagem clara e rastreável?
   - A branch de produção (`main`) permaneceu intocada?
4. **Sincronização de Documentação:**
   - O documento correspondente em `docs/` foi atualizado caso tenha havido mudança de regra ou contrato?

---

## 2. Emissão do Protocolo Proporcional

O agente seleciona o formato correspondente ao impacto da entrega:

### Se foi uma tarefa pontual ou consulta simples:
Emite a **Nota Curta**:
```markdown
**Resumo da Entrega:** [1 a 2 frases objetivas sobre o que foi executado]  
**Verificação Realizada:** [Comando de teste executado ou evidência encontrada]  
**Estado do Git:** [Branch ativa e confirmação de árvore de trabalho limpa]  
**Próxima tarefa:** [descrição curta] — **Modelo recomendado:** [leve | intermediário | mais capaz] ([motivo curto])
```

### Se envolveu código, etapa de roteiro ou passagem de bastão:
Emite o **Protocolo Completo de 9 Tópicos**:
```markdown
### PROTOCOLO DE ENCERRAMENTO E TRANSFERÊNCIA ENTRE AGENTES

1. **Objetivo da Sessão:** [O que foi solicitado e qual etapa foi executada]
2. **O que foi analisado:** [Lista de arquivos, rotas e documentos examinados]
3. **O que foi modificado:** [Lista de arquivos alterados com breve justificativa]
4. **O que foi testado e resultado:** [Comandos de validação executados com saídas reais coladas]
5. **O que não foi testado:** [Limitações de infraestrutura, mocks utilizados ou testes pendentes]
6. **Conferência visual pendente:** [Instrução de tela local se houver interface]
7. **Riscos e decisões pendentes:** [Efeitos colaterais potenciais e dúvidas em aberto]
8. **Estado do Git e Proteção da Main:** [Branch atual, hash do commit local e confirmação de que produção não foi tocada]
9. **Transferência e Próxima Ação:** 
   - *Nota de Andamento:* (Onde parou / O que falta / Não mexer / Como verificar / Modelo recomendado)
   - *Frase-Padrão para Retomada:* [Frase exata pronta para o usuário colar na próxima sessão]
   - *Linha final:* Próxima tarefa: [descrição curta] — Modelo recomendado: [leve | intermediário | mais capaz] ([motivo curto])
```

---

## 3. Instrução para o Usuário

Ao enviar o protocolo, o agente deve orientar o usuário a:
- Revisar a entrega visualmente caso envolva telas.
- Efetuar `/clear` (no Claude Code) ou abrir uma nova aba de chat para a próxima etapa, mantendo o consumo de tokens no nível mínimo.
