# Guia de Contribuição e Evolução do Framework

> **Status:** Norma de Governança Colaborativa  
> **Aplicação:** Todos os desenvolvedores, mantenedores e agentes de IA que propõem melhorias no framework.

---

## Em resumo: como contribuir (português simples)

1. **Faça um fork** deste repositório no GitHub (o botão *Fork*). Você ganha uma cópia sua, onde pode mudar o que quiser, à vontade.
2. **Instale a partir do seu fork** (veja o [INSTALAR](./INSTALAR.md), usando o endereço do seu fork) e adapte o framework ao seu projeto.
3. **Decida se a mudança é global ou pessoal:**
   - **Pessoal** (só faz sentido para você ou para o seu projeto): fica no seu fork. Não precisa enviar nada.
   - **Global** (qualquer pessoa, em qualquer projeto, se beneficiaria): envie para o framework original.
4. **Para enviar uma mudança global**, faça os commits numa branch do seu fork e abra um **Pull Request** (o botão *Compare & pull request* no GitHub). Preencha as 4 perguntas do modelo que aparece.
5. **O mantenedor decide.** Só ele aprova o que entra na versão global (`main`). Pode pedir ajustes ou explicar por que a mudança deve ficar só no seu fork. Isso não é recusa: adaptações pessoais são bem-vindas.

**Antes de enviar, confira:** nada de nomes dos seus projetos, e-mails, caminhos do seu computador, senhas ou chaves nos arquivos; os links funcionam; se mudou um comando em `skills/`, atualizou a ficha dele em [`manual/COMANDOS.md`](./manual/COMANDOS.md).

Os detalhes formais estão nas seções abaixo.

---

## 1. Princípios Gerais de Contribuição

O **FRAMEWORK-AGENTES-IA** é uma infraestrutura de governança reutilizável. Alterações em suas regras impactam múltiplos projetos consumidores.

Por isso, este repositório adota uma política rigorosa de **estabilidade, neutralidade e controle de versão**:
1. **Regras Universais não mudam silenciosamente:** Nenhum agente ou colaborador pode alterar regras do `core/` sem um processo formal de proposta, justificativa e aprovação humana.
2. **Neutralidade Tecnológica:** Nenhuma contribuição pode impor uma linguagem, framework, banco de dados ou provedor específico como regra obrigatória universal.
3. **Ausência de Fatos Fictícios:** Exemplos em templates e documentações devem ser claramente rotulados como ilustrativos. Proibido commitar decisões fictícias como se fossem aprovadas.
4. **Economia de Contexto:** Qualquer nova instrução deve ser enxuta. Se o texto for longo, deve ser modularizado e lido sob demanda via roteamento.

---

## 2. Fluxo para Proposição de Alterações

```text
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│ 1. Identificar  │ ──► │ 2. Elaborar     │ ──► │ 3. Validação    │ ──► │ 4. Homologação  │
│    Necessidade  │     │    Proposta RFC │     │    Automatizada │     │    Humana       │
└─────────────────┘     └─────────────────┘     └─────────────────┘     └─────────────────┘
```

### Etapa 1: Identificação e Justificativa
Uma melhoria identificada em um projeto específico **NÃO deve ser importada automaticamente para o framework universal**. Primeiro, deve-se avaliar se ela é:
- *Universal:* Aplicável à maioria absoluta dos projetos de software.
- *Específica de Domínio:* Deve ser alocada na pasta `profiles/` (ex: `profiles/FINANCEIRO.md`).
- *Específica de Ferramenta:* Deve ser alocada no adaptador correspondente da pasta `agentes/` (ex.: `agentes/CLAUDE.md`).

### Etapa 2: Elaboração da Proposta (RFC / Pull Request)
A alteração deve ser submetida em uma branch específica (ex: `feature/melhoria-core-riscos`):
- O commit deve seguir o padrão **Conventional Commits** (`feat:`, `fix:`, `docs:`, `refactor:`).
- O arquivo `CHANGELOG.md` deve ser atualizado na seção `[Unreleased]` ou na versão correspondente.

### Etapa 3: Validação Automatizada
Antes de submeter para revisão humana:
- Todos os links relativos devem resolver para arquivos válidos.
- A contagem de bytes do `AGENTS.md` canônico do framework deve permanecer dentro do teto recomendado de `< 8 KB` (`8.192 bytes`), mantendo o limite técnico da ferramenta (ex.: `24 KB` no Antigravity) e eventuais limites específicos de projetos consumidores claramente diferenciados.
- A matriz de compatibilidade das ferramentas não pode sofrer quebras não documentadas.

### Etapa 4: Homologação e Aprovação Humana
Nenhuma contribuição é integrada à branch `main` sem a aprovação formal e expressa do mantenedor do repositório.

---

## 3. Política de Versionamento Semântico (SemVer)

O framework segue rigorosamente o padrão `MAJOR.MINOR.PATCH`:
- **MAJOR (ex: 2.0.0):** Mudanças estruturais incompatíveis, reestruturação de pastas, alteração substancial na hierarquia normativa ou remoção de adaptadores.
- **MINOR (ex: 2.1.0):** Adição de novos perfis (`profiles/`), novos workflows, novos adaptadores de IA ou extensões compatíveis com o core existente.
- **PATCH (ex: 2.0.1):** Correções de texto, ajustes em links, esclarecimento de regras ou melhorias nos validadores sem alteração semântica de regras.
