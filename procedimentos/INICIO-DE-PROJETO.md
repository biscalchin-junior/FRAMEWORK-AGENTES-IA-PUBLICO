# PROCEDIMENTO OPERACIONAL PADRÃO (POP): INÍCIO DE PROJETO NOVO

> **Finalidade:** Guiar o agente de IA na inicialização e geração da estrutura de governança personalizada para um novo repositório de software a partir do Framework Universal.  
> **Quando usar:** Ao criar um novo produto do zero, antes de escrever o código da aplicação.

---

## 1. Fluxo de Execução em 5 Fases

```text
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│ 1. Reconhecer   │ ──► │ 2. Diagnosticar │ ──► │ 3. Personalizar │ ──► │ 4. Adaptar ao   │ ──► │ 5. Validar e    │
│    Intenção     │     │    Escopo       │     │    Governança   │     │    Domínio      │     │    Entregar     │
└─────────────────┘     └─────────────────┘     └─────────────────┘     └─────────────────┘     └─────────────────┘
```

---

## 2. Fase a Fase Detalhada

### Fase 1: Reconhecimento da Intenção e Stack
O agente deve coletar ou perguntar ao usuário:
1. **Nome do Produto e Descrição Curta:** O que a aplicação faz e para quem serve.
2. **Segmento de Negócio:** Qual é o domínio (financeiro, imobiliário, SaaS, e-commerce, saúde, logístico, etc.).
3. **Stack Inicial Pretendida:** Linguagem (TypeScript, Python, Go, Rust), framework (React, Next.js, Fastify, Nest, FastAPI), banco de dados (PostgreSQL, SQLite, MySQL) e ORM.
4. **Ferramentas de IA a Utilizar:** Quais agentes trabalharão no projeto (Claude Code, Antigravity, Cursor, etc.).

### Fase 2: Diagnóstico e Definições de Arquitetura
1. Definir a esteira de branches inicial (`desenvolvimento` $\rightarrow$ `main`).
2. Definir a estratégia de isolamento de tenants (se for multi-tenant ou multiusuário).
3. Levantar decisões técnicas iniciais a registrar como `APROVADO`.

### Fase 3: Personalização dos Arquivos de Governança
Utilizando os templates do diretório `modelos/`, o agente gera na raiz do novo projeto:
1. `AGENTS.md` personalizado com o nome do produto, stack, regras de negócio e precedência normativa.
2. `CLAUDE.md` importando `@AGENTS.md` e configurando modelos Opus/Sonnet/Haiku.
3. `GEMINI.md` ou `.agents/` configurando as regras nativas para Antigravity.
4. Estrutura básica de documentação em `docs/`:
   - `docs/INDICE-DOCUMENTACAO-E-ROTEAMENTO.md`
   - `docs/PRD-PRODUTO.md`
   - `docs/ARQUITETURA.md`
   - `docs/MODELO-DE-DADOS.md`
   - `docs/REFERENCIA-API.md`
   - `docs/cronograma.md`

### Fase 4: Adaptação ao Domínio de Negócio
O agente deve incorporar regras de negócio específicas daquele segmento:
- **Financeiro:** Precisão monetária (centavos/decimais fixos), conciliação, integridade transacional e rastreabilidade.
- **Imobiliário:** Relação imóvel-proprietário-corretor, dados geoespaciais, contratos e comissões.
- **Saúde / Hospitalar:** Segurança assistencial, proteção absoluta de prontuários, rastreabilidade de acessos e LGPD/HIPAA.
- **SaaS B2B:** Multi-tenancy lógico com RLS, isolamento por organização, planos, assinaturas e dunning.
- **E-commerce:** Controle de estoque atômico, cálculo de frete, gateway de pagamento e prevenção de fraudes.

### Fase 5: Validação Pré-Entrega
Antes de concluir a inicialização, o agente deve auditar os arquivos criados:
- [ ] O `AGENTS.md` está enxuto (teto recomendado do framework `< 8 KB`; em projetos consumidores, abaixo do limite técnico de `24 KB` da ferramenta)?
- [ ] Não há regras duplicadas entre `AGENTS.md` e `CLAUDE.md`?
- [ ] O índice de roteamento cobre todos os documentos criados?
- [ ] Nenhuma credencial ou segredo foi inserido?
- [ ] A esteira de branches está clara e a `main` protegida?

Ao final, apresentar a árvore de arquivos e orientar o usuário sobre o primeiro item do cronograma (`OP-01`).
