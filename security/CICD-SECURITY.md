# Segurança em Pipelines de Integração e Entrega Contínua (CI/CD)

**Versão:** 2.0.0  
**Área:** Segurança e Defesa em Profundidade (`security/`)  
**Status:** Vigente  
**Classificação de Risco:** R3/R4  

---

## 1. Princípios de Segurança em CI/CD

O pipeline de CI/CD representa o elo mais crítico entre o desenvolvimento de código e o ambiente de produção. Ele detém privilégios elevados para compilar binários, assinar pacotes e implantar infraestrutura.

Qualquer brecha na esteira automatizada pode permitir que um agente adulterado ou um commit não verificado comprometa o ambiente produtivo.

---

## 2. Regras Rígidas de Proteção de Branches (*Branch Protection*)

Para a branch principal (`main`, `master`) e branches de release (`release/*`):

1. **Vedação de Push Direto:** É expressamente proibido fazer push direto para a branch principal. Toda alteração deve tramitar obrigatoriamente por Pull Request (PR) ou Merge Request (MR).
2. **Aprovação Humana Obrigatória:** Exigir ao menos uma aprovação formal de revisor humano sênior antes do merge de PRs que alterem lógica de negócio, segurança, banco de dados ou infraestrutura.
3. **Checagens Obrigatórias de Status:** O merge só pode ser liberado se todas as etapas do pipeline passarem com sucesso (testes unitários, linter, SAST, secret scanning).
4. **Assinatura Obrigatória de Commits:** Exigir commits assinados digitalmente (GPG ou SSH) para garantir a identidade do autor e repelir spoofing de histórico.

---

## 3. Endurecimento de Workflows (GitHub Actions / GitLab CI)

Ao estruturar arquivos de automação (ex.: `.github/workflows/*.yml`):

### 3.1 Princípio de Menor Privilégio de Tokens
Configurar permissões mínimas no topo de cada workflow, concedendo privilégios de escrita apenas quando estritamente necessários:
```yaml
# Padrão seguro obrigatório no GitHub Actions
permissions:
  contents: read
  issues: none
  pull-requests: none
```

### 3.2 Fixação de Ações por Hash de Commit (SHA Pinning)
Nunca referenciar ações de terceiros usando tags mutáveis (`@v1`, `@main`). Sempre fixar pelo hash SHA-256 imutável do commit:
```yaml
# Incorreto (Vulnerável a sequestro de tag)
- uses: actions/checkout@v4

# Correto e Seguro (Imutável)
- uses: actions/checkout@b4ffde65f46336ab88eb53be808477a3936bae11 # v4.1.1
```

### 3.3 Runners Efêmeros e Isolamento
- Executar pipelines exclusivamente em runners limpos e efêmeros que sejam descartados após o término de cada job.
- Evitar runners compartilhados persistentes que retenham arquivos temporários ou variáveis entre builds de repositórios distintos.

---

## 4. Portões de Aprovação Manual para Deploy em Produção

Deploys para ambientes de Homologação (Staging) e Produção (Production) devem ser segregados:
- O deploy em Staging pode ocorrer de forma contínua após merge na branch principal.
- O deploy em Produção deve exigir aprovação manual explícita via *Environment Protection Rules* da plataforma de CI/CD, com registro de auditoria indicando o autorizador humano e o hash do release a ser implantado.

---

## 5. Ferramentas Integradas na Esteira (SAST, DAST e Scanners)

Toda esteira de validação deve incorporar os quatro pilares de segurança estática e dinâmica:

```
[ PULL REQUEST ]
        │
        ├──► 1. Secret Scanning (Gitleaks / Trufflehog)
        │
        ├──► 2. Linter & Tipagem Estrita (ESLint, TypeScript, Flake8, Mypy)
        │
        ├──► 3. SAST - Análise Estática de Código (Semgrep, SonarQube, CodeQL)
        │
        ├──► 4. Auditoria de Dependências (Trivy, Dependabot, npm audit)
        │
        ▼
[ MERGE APROVADO ]
        │
        ├──► 5. Build com Assinatura Digital de Imagem (Cosign / Sigstore)
        │
        └──► 6. Gate de Aprovação Manual ──► Deploy Produção
```
