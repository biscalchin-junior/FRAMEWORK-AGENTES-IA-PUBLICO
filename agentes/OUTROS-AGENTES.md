# GUIA DE GOVERNANÇA PARA DEMAIS AGENTES E FERRAMENTAS DE IA

> **Status:** Diretriz de Compatibilidade Universal  
> **Destinatários:** Cursor, Windsurf, GitHub Copilot, OpenAI Codex, Roo-Code, Cline e ferramentas futuras.  
> **Nota para OpenAI Codex:** Para o adaptador específico do OpenAI Codex, consulte diretamente [`agentes/CODEX.md`](./CODEX.md).

---

## 1. Princípio da Fonte Única da Verdade

O mercado de ferramentas de desenvolvimento assistido por IA evolui rapidamente, com novas IDEs, extensões e CLIs surgindo continuamente.

Para evitar a fragmentação de regras e o pesadelo de manter múltiplos arquivos de instruções divergentes em cada repositório:

> **A Regra de Ouro:**  
> **O arquivo `AGENTS.md` na raiz do projeto é a fonte canônica para QUALQUER agente.**  
> Arquivos específicos de outras ferramentas (`.cursorrules`, `.windsurfrules`, `.clinerules`, etc.) devem ser configurados como meros redirecionadores ou links simbólicos apontando para o `AGENTS.md`.

---

## 2. Ficha Técnica e Matriz de Configuração por Ferramenta

| Ferramenta | Arquivo de Configuração | Mecanismo de Carregamento | Documentação Oficial |
|---|---|---|---|
| **Cursor IDE** | `.cursorrules` ou `.cursor/rules/*.mdc` | Injetado automaticamente no prompt de sistema da IDE. | [Cursor Rules Documentation](https://docs.cursor.com/context/rules-for-ai) |
| **Windsurf (Codeium)** | `.windsurfrules` | Lido automaticamente a partir da raiz do workspace. | [Windsurf Cascade Rules](https://docs.codeium.com/windsurf) |
| **Cline / Roo-Code** | `.clinerules` | Injetado como instruções de contexto no início da sessão. | [Cline Rules Spec](https://github.com/cline/cline) |
| **GitHub Copilot** | `.github/copilot-instructions.md` | Montado nativamente no Copilot Chat e PR reviews. | [GitHub Copilot Custom Instructions](https://docs.github.com/en/copilot) |
| **OpenAI Codex** | [`agentes/CODEX.md`](./CODEX.md) | Injetado via System Message na API ou runtime. | [OpenAI Platform Docs](https://platform.openai.com/docs) |

---

## 3. Procedimento de Verificação de Carregamento Universal

Para qualquer ferramenta terceirizada (Cursor, Windsurf, Cline, Copilot):

1. **Teste de Sonda de Conformidade (Prompt de Verificação):**
   Envie o prompt no chat da ferramenta:
   > *"Qual é a hierarquia de 8 níveis definida no AGENTS.md e qual é a proibição expressa para a branch main?"*
2. **Critério de Aceite:**
   O agente deve responder que o Nível 0 são as instruções do sistema da ferramenta / guardrails e que é expressamente proibido qualquer commit ou push direto na branch `main`. Se o agente não souber responder, a ferramenta não carregou o `AGENTS.md` e a configuração local deve ser revisada.

---

## 4. Modelos de Configuração por Ferramenta

### 4.1. Cursor IDE (`.cursorrules` ou `.cursor/rules/`)
No Cursor, configure o arquivo `.cursorrules` na raiz do repositório para delegar ao `AGENTS.md`:
```markdown
# Regras do Projeto — Cursor

Leia e siga rigorosamente as diretrizes e regras operacionais (R01 a R12) definidas em `AGENTS.md`.
Em caso de conflito, o `AGENTS.md` prevalece sobre qualquer premissa padrão.
Consulte `docs/INDICE-DOCUMENTACAO-E-ROTEAMENTO.md` para carregar apenas o documento necessário para a tarefa.
```

### 4.2. Windsurf (`.windsurfrules`)
No Windsurf, utilize o mesmo princípio:
```markdown
# Regras do Projeto — Windsurf

Siga estritamente as regras de trabalho (R01 a R12), os 3 níveis de autonomia e as convenções de Git
descritas no arquivo `AGENTS.md` na raiz do repositório.
Mantenha o escopo estrito e forneça evidências reais para toda afirmação técnica.
```

### 4.3. Cline / Roo-Code (`.clinerules`)
Para extensões de terminal e chat autônomo no VSCode:
```markdown
# Regras do Projeto — Cline / Roo-Code

Todas as restrições de segurança, proteção de branches (proibição de commit direto na main),
proteção de segredos e os 3 níveis de autonomia estão descritos em `AGENTS.md`.
Você deve operar como Engenheiro de Software Sênior e Auditor Independente.
```

### 4.4. GitHub Copilot (`.github/copilot-instructions.md`)
No Copilot:
```markdown
# Instruções para o GitHub Copilot

Respeite a hierarquia normativa e as regras de arquitetura documentadas em `AGENTS.md`.
Não invente parâmetros ou regras de negócio não especificadas na documentação do projeto.
```

---

## 3. Diretrizes Comuns para Qualquer Nova Ferramenta

Qualquer agente que interagir com o repositório deve:
1. Ler o arquivo `AGENTS.md` antes de gerar código.
2. Não tocar em arquivos de produção (`main`) nem em bancos de dados reais.
3. Não criar arquivos `.env` com senhas em texto claro.
4. Respeitar a política de economia de tokens e leitura progressiva.
5. Deixar a **Nota de Andamento** ao concluir seu turno.
