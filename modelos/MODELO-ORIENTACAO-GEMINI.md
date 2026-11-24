# INSTRUÇÕES DO PROJETO — [NOME DO PROJETO] (GEMINI CLI)

> **Status:** Norma Operacional para Gemini CLI  
> **Hierarquia:** Este arquivo complementa as regras operacionais para execução no Gemini CLI. Todas as regras centrais (R01 a R12), precedência normativa, 3 níveis de autonomia e padrões de Git estão em `AGENTS.md` (na raiz do projeto consumidor).

---

## 1. DIRETRIZES OPERACIONAIS

1. **Fonte Única:** O arquivo `AGENTS.md` é a base vinculante. Se houver divergência, prevalece o `AGENTS.md`.
2. **Eficiência de Contexto:** Não leia diretórios inteiros recursivamente. Consulte primeiro `docs/INDICE-DOCUMENTACAO-E-ROTEAMENTO.md` e abra apenas o documento necessário para responder à solicitação.
3. **Alocação de Modelos:**
   - **Gemini Pro:** Análises complexas, auditorias de segurança, integridade relacional de banco e arquitetura.
   - **Gemini Flash:** Implementação de código diário, rotas, telas e suítes de testes.
   - **Gemini Flash-Lite:** Verificações rápidas, checagens de sintaxe e linting.
4. **Evidência Obrigatória:** Antes de declarar uma tarefa concluída, execute o comando de verificação e cole a saída real do terminal comprovando que os testes passaram.
5. **Procedimento de Verificação de Carregamento:** Rode a CLI com `--debug` ou pergunte ao agente quais são os 8 níveis de precedência normativa para certificar que o `AGENTS.md` está ativo no system prompt.
6. **Encerramento:** Forneça a Nota de Andamento e o estado do Git ao término da sessão.
