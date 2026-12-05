# POLÍTICA DE ECONOMIA DE TOKENS E EFICIÊNCIA DE CONTEXTO

> **Status:** Requisito Arquitetural Inegociável  
> **Aplicação:** Todos os agentes de IA, sessões de desenvolvimento, auditorias e revisões.

---

## 1. Princípio Fundamental e Regra de Ouro

A janela de contexto de um modelo de linguagem e as cotas semanais de inferência são recursos nobres, de custo financeiro e impacto computacional direto.

> [!IMPORTANT]
> **Economia de tokens é um requisito arquitetural, não um capricho estético.**  
> Janelas de contexto saturadas causam três problemas graves:
> 1. Degradação do raciocínio lógico do modelo (indução a alucinações e esquecimento de instruções centrais).
> 2. Aumento substancial da latência de resposta.
> 3. Consumo acelerado de cotas e aumento desnecessário de custos.

**Aviso Inviolável:** Economia de tokens **NUNCA** pode ser confundida com redução de qualidade técnica. Segurança, cobertura de testes, análises de integridade e verificações críticas jamais devem ser suprimidas sob o pretexto de economizar tokens.

---

## 2. As 14 Diretrizes de Eficiência de Contexto

### 1. Leitura Seletiva e Cirúrgica de Documentos
Nunca leia arquivos indiscriminadamente. Antes de abrir um documento, pergunte-se: "Este arquivo é estritamente indispensável para responder ou executar a tarefa atual?". Se a resposta não for um sim categórico, não o abra.

### 2. Proibição Absoluta de Varredura Integral do Repositório
É expressamente proibido rodar comandos que despejam o conteúdo de dezenas ou centenas de arquivos na sessão (como leituras recursivas sem filtros, comandos `cat *` ou scripts que concatenam pastas inteiras).

### 3. Uso do Índice de Documentação e Roteamento
Os projetos devem manter um roteador temático (ex: `docs/INDICE-DOCUMENTACAO-E-ROTEAMENTO.md` ou `PENDENCIAS.md`). O agente consulta primeiro o índice para saber o nome exato do arquivo que trata daquele assunto e abre **apenas** aquele arquivo.

### 4. Leitura com Faixas de Linhas (`StartLine` e `EndLine`)
Para documentos extensos (especificações de requisitos, PRDs, manuais longos, arquivos de dados), utilize as ferramentas de leitura delimitando os intervalos de linhas relevantes para o problema.

### 5. Uso de Referências e Links em vez de Duplicação
Não copie blocos gigantescos de regras ou código para dentro de outros documentos markdown. Utilize links relativos de intervalo de linhas (ex.: `caminho/arquivo.md#L10-L30`). No Claude Code, utilize o mecanismo `@AGENTS.md`. No Antigravity, utilize a diretiva de inclusão `@` apontando para o rótulo e caminho do arquivo.

### 6. Escalonamento Proporcional de Modelos de IA
Alinhe a capacidade do modelo à complexidade intrínseca da atividade:
- **Modelo mais capaz** (avançado, raciocínio profundo; ex: Claude Opus, Gemini Pro):
  - Definições de arquitetura de software e topologia de servidores.
  - Segurança, políticas de autorização, autenticação e auditorias integrais.
  - Modelagem relacional complexa, migrações críticas de banco e integridade transacional.
  - Resolução de bugs difíceis que já resistiram a tentativas anteriores.
- **Modelo intermediário** (padrão do dia a dia; ex: Claude Sonnet, Gemini Flash):
  - Criação de telas e componentes visuais seguindo o padrão já existente.
  - Criação de endpoints, controllers e serviços dentro de módulos estabelecidos.
  - Criação de testes unitários e de integração.
  - Atualização regular de documentação técnica.
- **Modelo leve** (rápido, baixo custo; ex: Claude Haiku, Gemini Flash-Lite):
  - Formatação mecânica de código, linting e checagens de sintaxe.
  - Leitura rápida de arquivos de log ou buscas de caminhos de arquivos.
  - Subagentes auxiliares cuja função seja puramente coletar dados pontuais.

Os nomes **mais capaz**, **intermediário** e **leve** são os usados na Nota de Andamento e na linha final de cada encerramento ([`core/CONTINUIDADE.md`](./core/CONTINUIDADE.md)).

### 7. Fatiamento de Tarefas Extensas em Etapas Independentes
Trabalhos grandes não devem ser realizados em uma única sessão "maratona". Divida o trabalho em roteiros numerados com etapas atômicas. Execute **uma etapa por sessão**, encerre com commit e libere a memória do agente.

### 8. Respostas Concisas e Sem Prolixidade
Evite introduções longas, saudações formais prolixas, explicações conceituais óbvias sobre o que é uma função ou um componente, ou a repetição literal de código que não foi modificado. Mostre apenas o que mudou e o porquê.

### 9. Revisão Pontual vs. Auditoria Integral
Não dispare uma auditoria integral de 5 etapas no projeto todo quando a tarefa for apenas revisar um bug em uma função isolada. Auditoria integral é uma rotina formal planejada, não um reflexo automático para cada commit.

### 10. Reaproveitamento de Análises Anteriores
Se uma análise técnica ou diagnóstico foi realizado na sessão anterior e registrado na Nota de Andamento ou no roteiro, o novo agente deve partir daquela conclusão como premissa válida, sem reiniciar toda a investigação do zero.

### 11. Proibição de Releitura de Arquivos na Mesma Sessão
Se o agente já leu um arquivo de regras no início da sessão, ele não deve reler o mesmo arquivo três turnos depois, a menos que tenha ocorrido uma edição externa.

### 12. Limpeza e Compactação de Histórico de Conversa
- **Claude Code:** Execute `/clear` quando um bloco funcional for concluído e comitado; execute `/compact` caso esteja no meio de uma tarefa extensa e o contexto comece a ficar saturado.
- **Antigravity:** Utilize `/compact` ou encerre sessões abrindo uma nova tarefa limpa e colando a frase-padrão de retomada.

### 13. Persistência de Decisões no Disco
Informações cruciais, decisões de arquitetura e pendências nunca devem residir apenas na "memória volátil do chat". Elas devem ser imediatamente salvas em arquivos físicos (`docs/decisoes-tecnicas.md`, roteiros ou `PENDENCIAS.md`). Assim, a próxima sessão pode ler o arquivo físico em 2 segundos sem precisar de histórico de conversa.

### 14. Encerramento com Dados Estruturados para Retomada
Toda sessão deve terminar deixando uma **Nota de Andamento** concisa (Onde parou, O que falta, Não mexer, Como verificar, Modelo recomendado) e uma **Frase-Padrão de Retomada**. Isso permite que o próximo agente comece a trabalhar em menos de 100 tokens de contexto inicial.

---

## 3. Matriz Comparativa: Desperdício vs. Eficiência

| Prática Ruim (Desperdício de Tokens) | Prática Recomendada (Alta Eficiência) |
|---|---|
| Dar `read_file` em 10 arquivos de regras de 500 linhas cada | Ler apenas o `AGENTS.md` e o doc específico do módulo via índice |
| Usar Claude Opus ou Gemini Pro para rodar `pnpm lint` ou formatar CSS | Usar Claude Haiku ou Gemini Flash para tarefas mecânicas |
| Manter uma sessão de 80 mensagens com histórico gigante | Encerrar a sessão a cada etapa concluída com commit e Nota de Andamento |
| Reexplicar toda a arquitetura do projeto no chat | Apontar para o arquivo físico de arquitetura já salvo em disco |
| Copiar o mesmo bloco de regras em 5 arquivos diferentes | Centralizar no `AGENTS.md` e incluir por referência (`@AGENTS.md`) |
| Realizar uma auditoria do sistema todo para um fix de 3 linhas | Rodar suíte local de testes pontual focada no módulo afetado |
