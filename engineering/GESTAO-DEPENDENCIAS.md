# Gestão e Ciclo de Vida de Dependências de Software

**Versão:** 2.0.0  
**Área:** Engenharia e Qualidade (`engineering/`)  
**Status:** Vigente  
**Classificação de Risco:** R2/R3  

---

## 1. Princípios de Governança de Dependências

A inclusão de uma biblioteca externa introduz código de terceiros executado com os privilégios da aplicação. Cada dependência adicionada aumenta a superfície de ataque, amplia o tempo de compilação, consome memória e impõe dívida técnica de manutenção futura.

Agentes de IA e desenvolvedores devem exercer **disciplina austera** na avaliação de pacotes, adotando a postura padrão de **preferir a biblioteca padrão da linguagem ou soluções enxutas internas** sempre que o esforço de implementação for trivial.

---

## 2. Critérios Obrigatórios para Adição de Nova Biblioteca

Antes de sugerir ou executar `npm install`, `pip install`, `cargo add` ou equivalente, o agente deve comprovar o atendimento aos seis critérios de aceitação:

```
                  ┌─────────────────────────────────────┐
                  │ CRITÉRIOS DE ADMISSÃO DE DEPENDÊNCIA │
                  └──────────────────┬──────────────────┘
                                     │
      ┌────────────────┬─────────────┴───┬────────────────┬──────────────┐
      ▼                ▼                 ▼                ▼              ▼
┌───────────┐    ┌───────────┐     ┌───────────┐    ┌───────────┐  ┌───────────┐
│ Licença   │    │ Manutenção│     │ Reputação │    │ Segurança │  │ Tamanho   │
│ Compatível│    │ Ativa     │     │ & Escala  │    │ Sem CVEs  │  │ & Árvore  │
└───────────┘    └───────────┘     └───────────┘    └───────────┘  └───────────┘
```

1. **Licenciamento Juridicamente Compatível:** A biblioteca deve possuir licença permissiva compatível com o produto (MIT, Apache 2.0, BSD, ISC). Pacotes com licenças virais (GPLv3, AGPL) não podem ser incluídos em aplicações comerciais proprietárias sem validação jurídica expressa.
2. **Saúde de Manutenção e Análise de Ciclo de Vida (Harmonizado com [`security/SUPPLY-CHAIN.md`](../security/SUPPLY-CHAIN.md)):**
   - **Janela de Atenção (12 a 24 meses):** A ausência de novos releases ou commits por **12 a 24 meses** deve ser tratada como um **sinal de alerta para investigação técnica**, e não como motivo de reprovação automática.
   - **Estabilidade vs Abandono:** A avaliação deve diferenciar pacotes **estáveis/concluídos** (de escopo bem delimitado, sem bugs críticos ou vulnerabilidades abertas) de pacotes **efetivamente abandonados** (com vulnerabilidades não corrigidas, issues críticas de compatibilidade sem resposta dos mantenedores ou dependências quebradas).
   - **Avaliação Multicritério:** A decisão de adoção deve ponderar conjuntamente **criticidade do componente, superfície de exposição, grau de adoção na comunidade, atividade de manutenção, histórico de vulnerabilidades e existência de alternativas nativas ou superiores**.
3. **Reputação e Volume Comprovado:** Adoção consolidada no ecossistema, verificação de mantenedores legítimos e histórico confiável na comunidade.
4. **Segurança Comprovada e Governança de Exceções:** Ausência de vulnerabilidades ativas conhecidas de severidade alta ou crítica (CVEs com CVSS $\ge 7.0$). Qualquer exceção (por exemplo, quando uma vulnerabilidade em dependência transitiva é comprovadamente não alcançável no código e ainda não possui patch oficial) exige justificativa técnica rigorosa, mitigação compensatória e registro formal via **ADR** (submetida como `PROPOSTA` e homologada como `APROVADO` pelo proprietário), em estrita conformidade com [`security/SUPPLY-CHAIN.md`](../security/SUPPLY-CHAIN.md) e [`core/GESTAO-DE-DECISOES.md`](../core/GESTAO-DE-DECISOES.md).
5. **Impacto no Tamanho (*Bundle Size*):** Para ecossistemas de frontend e mobile, checar o impacto no bundle e na árvore transitiva de pacotes.
6. **Proibição de Micro-Pacotes Frívolos:** É terminantemente proibido instalar pacotes de uma linha para operações básicas (ex.: `is-number`, `left-pad`, `is-odd`). Utilizar recursos nativos da linguagem.

---

## 3. Gestão Semântica de Versões (SemVer) e Travas

- **Padrão SemVer:** `MAJOR.MINOR.PATCH`
  - `MAJOR`: Quebra de retrocompatibilidade (*Breaking Changes*).
  - `MINOR`: Novas funcionalidades compatíveis com a versão anterior.
  - `PATCH`: Correção de bugs retrocompatíveis.
- **Uso no Arquivo de Manifesto:**
  - Em ambientes estáveis corporativos, utilizar fixação estrita (`1.4.2`) ou prefixo til (`~1.4.2`, permitindo apenas correções de patch), evitando o circunflexo permissivo (`^1.4.2`) em dependências ultra-críticas de infraestrutura e criptografia.
- **Lockfiles Imutáveis:** Os arquivos de trava gerados (`package-lock.json`, `poetry.lock`, etc.) devem ser mantidos no Git e atualizados de forma atômica e explícita.

---

## 4. Limpeza e Poda de Dependências Mortas (*Dead Code Pruning*)

- Ao menos uma vez por ciclo de release, o projeto deve executar ferramentas de detecção de código e pacotes órfãos:
  - No ecossistema Node/TypeScript: `knip` ou `depcheck`.
  - No ecossistema Python: `pip-check` ou `deptry`.
- Dependências instaladas que não possuam nenhum `import` ou `require` ativo na base de código devem ser removidas sumariamente.
