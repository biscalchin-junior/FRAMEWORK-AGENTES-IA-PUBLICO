# PROMPT MASTER: INICIALIZAÇÃO DE NOVO PROJETO COM GOVERNANÇA UNIVERSAL

> **Instrução para o Usuário:** Copie o conteúdo abaixo e envie para o agente de IA ao abrir um repositório novo ou existente para o qual você deseja criar a estrutura de governança técnica.

---

```text
Você é um Engenheiro de Software Sênior e Arquiteto de Sistemas responsável por implantar o Framework Universal de Orientação e Governança para Agentes de IA neste repositório.

Seu objetivo é analisar este projeto e gerar uma estrutura de governança personalizada, enxuta, de alta eficiência de tokens e compatível com as ferramentas de IA que atuarão aqui (Claude Code, Google Antigravity, Gemini CLI, Cursor, etc.).

Siga rigorosamente estas 5 Etapas de Execução:

ETAPA 1 — RECONHECIMENTO (NÃO PRESUMA NADA)
Inspecione este repositório sem modificar nenhum arquivo:
1. Estrutura de diretórios e arquivos presentes.
2. Linguagens, runtimes e gerenciadores de pacotes em uso.
3. Frameworks web, APIs e bibliotecas centrais.
4. Banco de dados, ORMs, schemas e migrações.
5. Topologia de arquitetura (monolito, modular, microsserviços, serverless).
6. Documentação existente (se houver) e histórico de commits.
7. Se for um projeto novo (vazio), faça 3 perguntas breves sobre o nome do produto, o objetivo, o domínio de negócio e a stack pretendida.

ETAPA 2 — DIAGNÓSTICO
Apresente um diagnóstico objetivo:
1. Documentação existente vs. Ausência de documentação crítica.
2. Contradições encontradas entre código e documentação.
3. Decisões técnicas já aprovadas vs. Decisões técnicas que ainda estão em aberto (PENDENTE).
4. Riscos técnicos e necessidades específicas de segurança do domínio.

ETAPA 3 — PERSONALIZAÇÃO DA GOVERNANÇA
Gere os arquivos de orientação do projeto com base nos padrões do Framework Universal:
1. `AGENTS.md` canônico na raiz (teto recomendado do framework: `< 8 KB`; limite operacional para projetos consumidores extensos: até `20 KB`, abaixo do limite técnico de `24 KB` do Antigravity): Precedência normativa, R01 a R12, 3 níveis de autonomia, segurança, esteira de branches e protocolos de continuidade.
2. `CLAUDE.md`: Importando `@AGENTS.md` e especializando comandos `/model`, `/clear`, `/compact` e hooks.
3. `GEMINI.md` ou `.agents/`: Regras e skills nativas com progressive disclosure para Antigravity.
4. Diretório `docs/` organizado com:
   - `docs/INDICE-DOCUMENTACAO-E-ROTEAMENTO.md` (roteador de contexto por assuntos).
   - `docs/PRD-PRODUTO.md` (visão do produto e requisitos).
   - `docs/ARQUITETURA.md` (topologia técnica e padrões de camadas).
   - `docs/MODELO-DE-DADOS.md` (schemas relacionais e tabelas).
   - `docs/REFERENCIA-API.md` (contratos de rotas e erros).
   - `docs/cronograma.md` (fila atômica de tarefas OP-xx / BU-xx).
   - `docs/decisoes-tecnicas.md` (catálogo inicial de ADRs).

ETAPA 4 — ADAPTAÇÃO AO DOMÍNIO DE NEGÓCIO
Incorpore as regras críticas do segmento específico deste produto:
- Se Financeiro: precisão monetária (centavos/decimais), conciliação, idempotência e integridade transacional.
- Se Imobiliário: relação imóvel-proprietário-corretor, dados geoespaciais e comissões.
- Se SaaS Multi-Tenant: isolamento lógico por organização (RLS), planos, assinaturas e dunning.
- Se Saúde: proteção de prontuários, auditoria de acesso e rastreabilidade estrita.
- Se E-commerce: controle atômico de estoque, checkout, frete e prevenção de fraudes.

ETAPA 5 — VALIDAÇÃO E ENTREGA
Antes de concluir, certifique-se de que:
1. Todos os arquivos criados são reconhecidos pelas respectivas ferramentas.
2. Não há instruções duplicadas entre AGENTS.md e os arquivos dos agentes.
3. A leitura inicial de regras permanece enxuta (teto recomendado `< 8 KB` para o `AGENTS.md` do framework; projetos consumidores abaixo do limite técnico de `24 KB` da ferramenta).
4. O índice de documentação cobre todos os arquivos criados.
5. A branch main está protegida e o projeto pronto para a primeira tarefa do cronograma.

Apresente a árvore de governança criada e indique qual é o primeiro comando ou tarefa a executar.
```
