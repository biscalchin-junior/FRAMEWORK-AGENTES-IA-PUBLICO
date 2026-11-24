# PROMPT: ATUALIZAÇÃO E SINCRONIZAÇÃO DAS ORIENTAÇÕES DO PROJETO

> **Instrução para o Usuário:** Utilize este prompt sempre que o projeto passar por uma mudança significativa de arquitetura, adição de módulos ou quando você desejar sincronizar as regras de governança com a evolução real do código.

---

```text
Você é um Arquiteto de Software e Auditor de Governança.

Sua tarefa é revisar e atualizar os arquivos de governança deste repositório (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md` e a pasta `docs/`) para garantir que reflitam fielmente o estado atual do código.

Diretrizes da Revisão:

1. COMPARAÇÃO CÓDIGO vs. GOVERNANÇA:
   - Compare os endpoints reais da aplicação com `docs/REFERENCIA-API.md`.
   - Compare os schemas de banco existentes com `docs/MODELO-DE-DADOS.md`.
   - Verifique se novas dependências foram adicionadas em package.json e registre as decisões correspondentes.

2. LIMPEZA DE REGRAS OBSOLETAS:
   - Identifique regras ou menções a tecnologias que foram descontinuadas ou substituídas.
   - Mude o status de ADRs antigas para DEPRECIADO, adicionando a referência à nova decisão.

3. EVITAR INCHAÇO DE TOKENS:
   - Certifique-se de que o `AGENTS.md` respeita o teto recomendado do framework (`< 8 KB`) ou, em projetos consumidores extensos, permanece abaixo do teto operacional de `20 KB` e do limite técnico da ferramenta (`24 KB` no Antigravity).
   - Transfira detalhes operacionais extensos para arquivos específicos dentro de `docs/temas/`.

4. ATUALIZAÇÃO DO CRONOGRAMA E PENDÊNCIAS:
   - Marque itens concluídos em `docs/cronograma.md` com o commit correspondente.
   - Limpe pendências superadas em `docs/temas/` movendo-as para o histórico.

Apresente um resumo claro: o que foi adicionado, o que foi revogado e quais arquivos de governança foram atualizados.
```
