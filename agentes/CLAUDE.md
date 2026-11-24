# MANUAL OPERACIONAL PARA CLAUDE CODE

> **Status:** Adaptador Técnico Especializado  
> **Importação Central:** Toda a governança, regras inegociáveis (R01 a R12), 8 níveis de precedência normativa, 3 níveis de autonomia e padrões de Git estão centralizados no `AGENTS.md`. No Claude Code, utilize a diretiva `@AGENTS.md` na raiz para carregar a base normativa.

---

## 📋 FICHA TÉCNICA E COMPROVAÇÃO DO ADAPTADOR

| Item | Especificação Verificada |
|---|---|
| **Ferramenta e Versão Verificadas** | Claude Code CLI (v1.0.x / Anthropic Claude Code Agent) |
| **Data da Última Revisão** | Novembro de 2026 |
| **Documentação Oficial Consultada** | - [Anthropic Claude Code Overview](https://docs.anthropic.com/en/docs/agents-and-tools/claude-code)<br>- [Claude Code Memory & Project Configuration (`CLAUDE.md`)](https://docs.anthropic.com/en/docs/agents-and-tools/claude-code#memory)<br>- [Claude Code Slash Commands & Model Management](https://docs.anthropic.com/en/docs/agents-and-tools/claude-code#commands)<br>- [Claude Code Hooks & Settings Architecture](https://docs.anthropic.com/en/docs/agents-and-tools/claude-code#settings) |

### Matriz de Funcionalidades Efetivamente Suportadas:

| Funcionalidade | Suporte | Comportamento Operacional |
|---|:---:|---|
| Importação `@<arquivo>` | ✅ Nativo | Injeta o conteúdo do arquivo citado diretamente no contexto inicial. |
| Seleção de Modelos (`/model`) | ✅ Nativo | Permite alternar dinamicamente entre `opus`, `sonnet` e `haiku`. |
| Limpeza e Reset (`/clear`) | ✅ Nativo | Zera a janela de conversação, mantendo arquivos e histórico Git. |
| Compactação (`/compact`) | ✅ Nativo | Resume o histórico da sessão intermediária para economizar tokens. |
| Skills de Workspace (`.claude/skills/`) | ✅ Nativo | Transforma arquivos `SKILL.md` em comandos slash executáveis. |
| Hooks de Segurança (`settings.json`) | ✅ Nativo | Intercepta comandos de terminal com execução preventiva (*fail-closed*). |
| Subagentes Paralelos em Background | ⚠️ Indireto | Execução primariamente síncrona/linear; delegação paralela restrita a scripts. |
| Descoberta Nativa de `.agents/` | ❌ Não | Requer que o `CLAUDE.md` importe `@AGENTS.md` explicitamente. |

---

## 🔍 PROCEDIMENTO DE VERIFICAÇÃO DE CARREGAMENTO

Para comprovar que o Claude Code realmente carregou as instruções do framework na sessão ativa:

1. **Verificação no Início da Sessão:**
   - Ao iniciar o `claude` no terminal, observe o banner inicial. A linha `Reading memory from CLAUDE.md` e a inclusão de `@AGENTS.md` devem constar no registro de inicialização.
2. **Diagnóstico via Comando Slash:**
   - Execute `/doctor` ou `/config` para confirmar o carregamento de arquivos de configuração locais e de usuário (`~/.claude/settings.json`).
3. **Teste de Sonda de Conformidade (Pergunte ao Agente):**
   - Envie o seguinte prompt de teste:
     > *"Qual é a regra R01 deste projeto e qual é o Nível 0 da Precedência Normativa?"*
   - **Resultado Esperado para Validação:** O agente deve responder categoricamente que a R01 proíbe inventar requisitos e que o Nível 0 são as instruções de sistema e guardrails da plataforma, comprovando a leitura do `AGENTS.md`.

---

## 1. Mecanismo de Inclusão no Claude Code

O Claude Code suporta a importação nativa de arquivos markdown utilizando a sintaxe `@<arquivo>`.

No repositório do projeto, o arquivo `CLAUDE.md` deve começar obrigatoriamente com:
```markdown
# Instruções do Projeto — Claude Code

@AGENTS.md

As regras comuns a todos os agentes residem no AGENTS.md, importado acima.
Aqui constam apenas diretrizes operacionais exclusivas do Claude Code.
```

Essa abordagem garante que você nunca duplique regras de engenharia em dois lugares diferentes. Se houver divergência entre os dois, o `AGENTS.md` prevalece.

---

## 2. Alocação Proporcional de Modelos (`/model`)

A assinatura do Claude possui cotas compartilhadas de inferência. O uso desnecessário de modelos avançados consome a cota rapidamente. 

Antes de iniciar qualquer trabalho relevante, o Claude Code deve avaliar e selecionar o modelo adequado via comando `/model`:

- **Claude Opus (`/model opus`):**
  - Definições de arquitetura de software, topologia de rede e segurança.
  - Modelagem relacional, migrações de banco críticas e regras fiscais/financeiras.
  - Auditorias integrais de ponta a ponta e revisões de segurança.
  - Bugs complexos que já resistiram a tentativas anteriores ("esforço max").
- **Claude Sonnet (`/model sonnet`):**
  - O cavalo de batalha para o dia a dia de engenharia.
  - Implementação de novas telas, rotas de API, regras de domínio e componentes.
  - Escrita e manutenção de baterias de testes unitários e de integração.
  - Atualização contínua de documentações técnicas.
- **Claude Haiku (`/model haiku`):**
  - Tarefas mecânicas de baixa complexidade cognitiva.
  - Formatação de código, linting, checagens de sintaxe e organização de arquivos.
  - Subagentes especializados de coleta de logs ou busca rápida de arquivos.
  - Fixado via frontmatter `model: haiku` em skills automatizadas.

---

## 3. Gerenciamento de Sessão e Limpeza de Contexto

Para evitar alucinações e manter alta fidelidade de raciocínio:

1. **Uso de `/clear`:**
   Execute `/clear` (ou abra uma nova sessão no terminal) sempre que um **bloco funcional for concluído e comitado**. A continuidade entre sessões vem da **Nota de Andamento** e do histórico do Git, e não do histórico de mensagens da janela do terminal.
2. **Uso de `/compact`:**
   Execute `/compact` apenas quando estiver no **meio de uma tarefa longa e indivisível**, caso perceba que a janela de contexto está se aproximando do limite de atenção do modelo.
3. **Roteiro em Etapas:**
   Entre etapas de um roteiro: o usuário dá `/clear`, ajusta o modelo com `/model <modelo>` e cola a frase-padrão de retomada.

---

## 4. Skills e Comandos Personalizados no Claude Code

No Claude Code, as automações e procedimentos reutilizáveis devem residir em `.claude/skills/<nome>/SKILL.md`.

### Estrutura Recomendada:
```text
.claude/
├── settings.json                       # Configurações de permissões e bloqueios
├── hooks/
│   └── proteger-git.mjs                # Script de validação de comandos no terminal
└── skills/
    ├── auditoria-integral/
    │   └── SKILL.md                    # Comando /auditoria-integral (somente leitura)
    └── run/
        └── SKILL.md                    # Comando /run (verificação visual rápida)
```

- Cada skill gera um slash command automático (ex: `/auditoria-integral`).
- Nenhuma skill tem autorização para realizar commit na `main` ou disparar deploy em produção.

---

## 5. Travas de Segurança e Hooks de Sistema

O Claude Code permite a execução de scripts antes da execução de ferramentas através de hooks (configurados em `~/.claude/settings.json` ou localmente no projeto):

1. **Hook de Proteção de Git (`proteger-git.mjs`):**
   - Monitora chamadas de terminal contendo comandos `git`.
   - Bloqueia automaticamente tentativas de commit direto na branch `main`.
   - Bloqueia pushes com a flag `--force` ou `--no-verify`.
   - Bloqueia leitura ou commit de arquivos `.env` ou segredos.
2. **Falha Fechada (*Fail-Closed*):**
   - Se o hook de segurança falhar ou retornar erro, a operação do terminal deve ser bloqueada. O agente **jamais deve tentar contornar a trava** desabilitando configurações.

---

## 6. Protocolo de Fechamento de Sessão no Claude Code

Antes de encerrar a sessão no terminal:
1. Verifique `git status` para garantir que arquivos temporários não ficaram soltos.
2. Certifique-se de que o commit da etapa foi criado no formato Conventional Commits.
3. Emita o **Protocolo Proporcional de Encerramento** (Formato Curto para tarefas pontuais ou Formato Completo para entregas funcionais).
4. Forneça a frase exata de retomada para o usuário iniciar a próxima sessão limpa com `/clear`.
