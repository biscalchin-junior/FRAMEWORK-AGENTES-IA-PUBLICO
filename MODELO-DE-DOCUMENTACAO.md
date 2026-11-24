# MODELO DE DOCUMENTAÇÃO E ROTEAMENTO SELETIVO DE CONTEXTO

> **Status:** Padrão Arquitetural de Documentação Técnica  
> **Aplicação:** Todos os projetos novos e legados governados pelo framework.

---

## 1. Princípio da Documentação como Fonte Viva da Verdade

Em projetos acelerados por agentes de inteligência artificial, o código muda com rapidez. Uma documentação desatualizada ou prolixa produz dois efeitos nefastos:
1. Agentes tomam decisões baseadas em regras antigas que já foram revogadas.
2. Agentes gastam milhares de tokens lendo documentos gigantescos e redundantes.

**A Solução do Framework:**
A documentação é estruturada de forma **modular, roteada por assuntos e estritamente sincronizada com o código**.

---

## 2. Estrutura Padrão Recomendada do Diretório `docs/`

```text
docs/
│
├── INDICE-DOCUMENTACAO-E-ROTEAMENTO.md # O Roteador de Contexto (leitura rápida)
├── PRD-PRODUTO.md                     # Visão de negócio, personas e regras centrais
├── ARQUITETURA.md                     # Topologia, padrões e componentes técnicos
├── MODELO-DE-DADOS.md                 # Schemas relacionais, tabelas e chaves
├── REFERENCIA-API.md                  # Contratos de endpoints, payloads e erros
├── CRITERIOS-QUALIDADE.md             # Padrões de testes e aceitação do projeto
├── cronograma.md                      # Fila de tarefas atômicas numeradas (OP-xx)
│
├── temas/                             # Pastas temáticas para leitura sob demanda
│   ├── autenticacao.md
│   ├── faturamento-e-planos.md
│   ├── modulo-principal.md
│   └── integracoes-externas.md
│
├── roteiros/                          # Roteiros de execução por etapas atômicas
│   ├── roteiro-fase-1-fundacao.md
│   └── roteiro-refatoracao-importacao.md
│
└── auditorias/                        # Relatórios imutáveis de auditorias realizadas
    ├── 2026-11-auditoria-auth.md
    └── 2026-12-auditoria-banco.md
```

---

## 3. O Documento Roteador (`INDICE-DOCUMENTACAO-E-ROTEAMENTO.md`)

Este é o documento-chave para a **Economia de Tokens**. Em vez de carregar todos os arquivos de `docs/`, o agente lê apenas este índice temático para saber exatamente onde encontrar a informação necessária.

### Modelo do Índice de Roteamento:
```markdown
# ÍNDICE TEMÁTICO E ROTEAMENTO DE CONTEXTO

Ao trabalhar em uma tarefa, localize o assunto na tabela abaixo e abra **exclusivamente** o documento indicado.

| Assunto / Módulo | O que contém | Documento a Consultar |
|---|---|---|
| Visão Geral e Planos | Requisitos de produto, roadmap e personas | `docs/PRD-PRODUTO.md` |
| Topologia e Stack | Arquitetura, servidores e padrões de código | `docs/ARQUITETURA.md` |
| Tabelas e Banco | Schemas relacionais, chaves e migrações | `docs/MODELO-DE-DADOS.md` |
| Endpoints e Rotas | Parâmetros de API, contratos Zod e erros | `docs/REFERENCIA-API.md` |
| Autenticação e Sessões | Login, tokens, cookies e permissões | `docs/temas/autenticacao.md` |
| Cobrança e Assinaturas | Gateway, faturas, webhooks e dunning | `docs/temas/faturamento-e-planos.md` |
| Fila de Tarefas Ativas | Próximos itens de desenvolvimento | `docs/cronograma.md` |
```

---

## 4. Classificação de Estados Normativos em Documentos

Todo requisito, decisão técnica ou regra descrita nos documentos deve conter explicitamente seu estado de validação:

- **`APROVADO`:** Decisão confirmada e homologada pelo proprietário do projeto. É requisito vinculante para os agentes.
- **`PROPOSTA`:** Ideia, sugestão técnica ou melhoria documentada que ainda aguarda deliberação humana. O agente **não pode** implementar sem aval prévio.
- **`HIPÓTESE`:** Diagnóstico preliminar, dedução ou premissa técnica que ainda carece de validação prática ou testes empíricos.
- **`PENDENTE`:** Ponto de dúvida ou definição essencial (comercial, jurídica ou técnica) ainda em aberto. Exige consulta ao usuário.
- **`DEPRECIADO`:** Regra, endpoint, rota ou requisito anterior formalmente revogado. O agente deve ignorar implementações depreciadas.

---

## 5. Regra da Atualização Sincronizada (*Living Documentation*)

Toda sessão que alterar código ou comportamento do sistema deve seguir a regra:

> **"Mudou o código = Atualizou o documento na mesma sessão."**

- Se uma rota nova foi criada: documente no `docs/REFERENCIA-API.md`.
- Se uma coluna foi adicionada ao banco: atualize o `docs/MODELO-DE-DADOS.md`.
- Se um item do cronograma foi concluído: marque como `[CONCLUÍDO]` no `docs/cronograma.md` e aponte o commit.

Não deixe para documentar em "sessões futuras de documentação". A documentação em atraso é uma dívida técnica que se multiplica a cada interação com agentes de IA.
