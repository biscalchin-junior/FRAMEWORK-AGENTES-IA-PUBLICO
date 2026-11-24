# PROCEDIMENTO OPERACIONAL PADRÃO (POP): ANÁLISE DE PROJETO EXISTENTE

> **Finalidade:** Diagnosticar um repositório de software em andamento (legado ou ativo), extrair suas regras implícitas e estruturar a governança para agentes de IA sem alterar o código de aplicação.  
> **Modo Operacional:** Estritamente Somente Leitura durante a análise.

---

## 1. As 4 Etapas da Engenharia Reversa de Governança

```text
┌─────────────────────────┐     ┌─────────────────────────┐     ┌─────────────────────────┐     ┌─────────────────────────┐
│ 1. Varredura Não-       │ ──► │ 2. Diagnóstico de       │ ──► │ 3. Mapeamento de        │ ──► │ 4. Implantação da       │
│    Intrusiva da Base    │     │    Lacunas e Riscos     │     │    Regras Implícitas    │     │    Governança           │
└─────────────────────────┘     └─────────────────────────┘     └─────────────────────────┘     └─────────────────────────┘
```

---

## 2. Passo a Passo Operacional

### Etapa 1: Varredura Não-Intrusiva da Base
O agente deve inspecionar a raiz do repositório procurando por:
1. **Manifestos de Dependências:** `package.json`, `pnpm-workspace.yaml`, `requirements.txt`, `pyproject.toml`, `go.mod`, `Cargo.toml`, `pom.xml`.
2. **Definições de Banco de Dados:** Pastas `prisma/`, `drizzle/`, `migrations/`, `schemas/`, `entities/`.
3. **Configurações de Ambientes:** `docker-compose.yml`, `Dockerfile`, `.env.example`, pipelines em `.github/workflows/`.
4. **Documentação Prévia:** `README.md`, pastas `docs/`, wikis ou manuais existentes.
5. **Histórico de Commits:** `git log -10 --oneline` para identificar padrões de branches e autores.

### Etapa 2: Diagnóstico de Lacunas e Riscos Técnicos
Identificar os pontos cegos do projeto:
- **Ausência de Documentação:** Não há explicação clara das regras de negócio ou de como rodar o projeto localmente?
- **Riscos de Segurança:** Existem credenciais ou arquivos `.sqlite` commitados no histórico Git? O `.gitignore` está incompleto?
- **Falta de Testes ou Verificações:** Há ausência de linter, typecheck ou testes automatizados configurados?
- **Decisões em Aberto:** Existem TODOs críticos espalhados no código indicando decisões incompletas?

### Etapa 3: Mapeamento de Regras Implícitas
A partir da leitura de schemas e rotas, deduzir as regras centrais:
- Quais entidades representam os clientes ou organizações?
- Há isolamento de dados por tenant ou é monousuário?
- Quais são os principais fluxos de status (ex: pedido pendente $\rightarrow$ pago $\rightarrow$ enviado $\rightarrow$ cancelado)?
- Quais integrações externas são chamadas (gateways, e-mails, mapas, etc.)?

### Etapa 4: Implantação da Estrutura de Governança
Sem alterar uma única linha do código da aplicação, criar:
1. `AGENTS.md` canônico na raiz com a stack real mapeada e as 12 regras universais.
2. `CLAUDE.md` e `GEMINI.md` configurados para os agentes em uso.
3. Diretório `docs/` organizado com o índice temático de roteamento (`INDICE-DOCUMENTACAO-E-ROTEAMENTO.md`).
4. Arquivo de pendências ou cronograma inicial (`docs/cronograma.md`) categorizando os débitos técnicos encontrados como itens do backlog.

Ao concluir, apresentar o relatório diagnóstico ao proprietário com os achados e a confirmação de implantação da governança.
