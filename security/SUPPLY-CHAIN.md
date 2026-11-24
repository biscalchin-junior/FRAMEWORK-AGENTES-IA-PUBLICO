# Segurança da Cadeia de Suprimentos de Software (Supply Chain)

**Versão:** 2.0.0  
**Área:** Segurança e Defesa em Profundidade (`security/`)  
**Status:** Vigente  
**Classificação de Risco:** R3/R4  

---

## 1. O Problema da Cadeia de Suprimentos

A cadeia de suprimentos de software engloba todos os componentes externos incorporados a um produto: bibliotecas de terceiros, pacotes open source, ferramentas de build, imagens base de contêineres e plugins de editores.

Ataques à cadeia de suprimentos exploram a confiança implícita nos ecossistemas de pacotes (npm, PyPI, Maven, crates.io) para injetar códigos maliciosos que são executados com os privilégios da aplicação ou do desenvolvedor.

---

## 2. Ameaças Principais e Defesas

| Ameaça | Descrição | Defesa Obrigatória |
| :--- | :--- | :--- |
| **Typosquatting** | Publicação de pacotes maliciosos com nomes similares aos legítimos (ex.: `reqeusts` vs `requests`). | O agente deve conferir o nome exato, quantidade de downloads semanais e mantenedor antes de sugerir a adição de qualquer biblioteca. |
| **Dependency Confusion** | Servidor público de pacotes sobrepondo pacotes internos com versão superior. | Configurar escopos protegidos com namespace próprio (ex.: `@empresa/pacote`) e fontes de registro privadas prioritárias. |
| **Comprometimento de Mantenedores** | Conta de mantenedor legítimo hackeada e usada para publicar versão contaminada. | Fixação estrita de versões e verificação de hashes/checksums nos arquivos de trava (*lockfiles*). |
| **Scripts Maliciosos de Instalação** | Execução de comandos arbitrários em ganchos `preinstall` ou `postinstall`. | Em ambientes de build não confiáveis ou de análise preliminar por agentes, utilizar a flag `--ignore-scripts` onde aplicável. |

---

## 3. Gestão Rígida de Arquivos de Trava (*Lockfiles*)

1. **Compromisso no Repositório:** Os arquivos de trava gerados pelos gerenciadores de pacotes (`package-lock.json`, `pnpm-lock.yaml`, `yarn.lock`, `poetry.lock`, `Cargo.lock`, `go.sum`) **devem ser versionados no Git obrigatoriamente**.
2. **Instalações Determinísticas em CI:**
   - Em pipelines de build e teste automatizado, utilizar comandos de instalação estrita baseados exclusivamente no lockfile:
     - Node: `npm ci` (proibido usar `npm install` no pipeline de produção).
     - Python: `poetry install --no-root` ou `pip install --require-hashes -r requirements.txt`.
3. **Proibição de Atualização Autônoma sem Justificativa:** Agentes de IA não devem executar comandos amplos de `npm update` ou `pip install -U` que atualizem indiscriminadamente dezenas de dependências em segundo plano.

---

## 4. Geração e Gestão de SBOM (Software Bill of Materials)

Para garantir transparência e rastreabilidade:
- Os projetos devem gerar um inventário automatizado de componentes (**SBOM**) em formato padronizado (CycloneDX ou SPDX) a cada release candidata a produção.
- Ferramental sugerido:
  - `syft` (Anchore) para geração de SBOM a partir de imagens e diretórios.
  - `cdxgen` para ecossistemas Node, Python e Java.

---

## 5. Auditoria Automatizada e Varredura de CVEs

Todo pipeline de integração contínua (CI) deve conter etapas obrigatórias de varredura de vulnerabilidades de dependências:

```bash
# Exemplos de verificação em pipelines de CI
npm audit --audit-level=high
pip-audit --strict
cargo audit
trivy fs --severity HIGH,CRITICAL .
```

### Critérios de Aceite para PRs:
- **Zero CVEs Críticos ou Altos:** Bloqueio imediato do merge caso uma dependência direta ou indireta introduza vulnerabilidade com score CVSS $\ge 7.0$ sem correção disponível ou exceção aprovada formalmente via ADR.
- **Dependências Órfãs / Descontinuadas:** Evitar pacotes sem manutenção ativa há mais de 24 meses ou com menos de 3 mantenedores ativos em componentes centrais de segurança.
