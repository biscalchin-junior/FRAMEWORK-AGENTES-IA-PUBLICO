# GOVERNANÇA DE PROJETO, PAPEIS E CICLO DE VIDA

> **Área:** `core/` — Governança Universal  
> **Status:** Norma Organizacional para Projetos Assistidos por IA  
> **Aplicação:** Todos os projetos de software governados pelo framework.

---

## 1. Papéis e Responsabilidades no Ecossistema

O framework define com clareza três papéis fundamentais:

```text
┌────────────────────────┐      ┌────────────────────────┐      ┌────────────────────────┐
│      PROPRIETÁRIO      │      │    AGENTE EXECUTOR     │      │     AGENTE AUDITOR     │
│     (Humano/Decisor)   │      │   (Pair Programmer)    │      │  (Revisor Independente)│
│ • Autoriza escopos     │      │ • Codifica no escopo   │      │ • Diagnóstico passivo  │
│ • Homologa ADRs        │      │ • Executa loop fechado │      │ • 100% somente leitura │
│ • Autoriza deploy/prod │      │ • Registra andamento   │      │ • Emite relatórios     │
└────────────────────────┘      └────────────────────────┘      └────────────────────────┘
```

### 1.1. O Proprietário (Decisor Humano)
- O responsável final pelo produto, segurança e código em produção.
- Único com autoridade para aprovar ADRs, alterar branches protegidas (`main`), autorizar deploys e liberar operações financeiras ou de infraestrutura (R4).

### 1.2. O Agente Executor
- Atua como engenheiro sênior no desenvolvimento ativo dentro da branch autorizada (`desenvolvimento` ou feature branch).
- Executa a suíte de loop fechado (`typecheck`, `lint`, testes unitários) antes de propor commits.
- Atualiza a documentação técnica na mesma sessão e emite a Nota de Andamento.

### 1.3. O Agente Auditor
- Atua como revisor técnico e especialista em segurança totalmente desacoplado da execução.
- Opera em **modo estritamente somente leitura**: inspeciona código, schemas e documentações, emite relatórios com matriz de criticidade e planos de ação, mas **nunca altera arquivos**.

---

## 2. O Ciclo de Vida de Governança

Todo projeto de software assistido pelo framework atravessa 6 fases estruturadas:

```text
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│ 1. Inicialização│ ──► │ 2. Planejamento │ ──► │ 3. Execução     │
│    (Governança) │     │    (Roteiros)   │     │    (Atômica)    │
└─────────────────┘     └─────────────────┘     └─────────────────┘
         │
         ▼
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│ 4. Revisão      │ ──► │ 5. Auditoria    │ ──► │ 6. Evolução     │
│    Adversarial  │     │    (Read-Only)  │     │    e Manutenção │
└─────────────────┘     └─────────────────┘     └─────────────────┘
```

1. **Inicialização:** Implantação dos arquivos de governança universais e adaptadores de ferramenta.
2. **Planejamento:** Quebra de requisitos em roteiros de etapas atômicas numeradas com critério de pronto.
3. **Execução:** Ciclo "Uma Etapa por Sessão", validação em loop fechado e commits atômicos.
4. **Revisão:** Verificação adversarial de regressões, cenários de borda e concorrência antes de merges.
5. **Auditoria:** Varredura periódica de conformidade documental, segurança de dados e limites modulares.
6. **Evolução:** Sincronização e atualização controlada do framework e das decisões técnicas.

---

## 3. Diretriz Anti-Proliferação Documental

> [!IMPORTANT]
> **Documentação Útil vs. Inchaço de Arquivos:**  
> A documentação técnica deve ser uma ferramenta de precisão, não um gerador de dívida técnica ou desperdício de tokens.

Para evitar a criação desordenada de arquivos markdown:
1. **Regra da Não-Duplicação:** Se um conceito já está definido no `core/`, não o reescreva em documentos de projeto; faça um link relativo.
2. **Consolidação Obrigatória:** Se dois documentos tratarem do mesmo assunto com escopos complementares, eles devem ser unificados em um único documento modular.
3. **Padrão de Roteamento:** O projeto deve manter um único roteador de leitura (`docs/INDICE-DOCUMENTACAO-E-ROTEAMENTO.md`). Arquivos não indexados no roteador são considerados órfãos e devem ser integrados ou removidos.

---

## 4. Preservação de Alterações Preexistentes

- O agente **jamais** deve sobrescrever ou descartar alterações de código ou documentação realizadas manualmente pelo usuário sem autorização expressa.
- Antes de iniciar qualquer trabalho, o agente executa `git status` e `git diff`. Se houver alterações não comitadas feitas pelo usuário, o agente deve reportá-las e perguntar se deve mantê-las ou integrá-las.
