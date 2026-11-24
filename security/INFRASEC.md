# Segurança de Infraestrutura e Contêineres (InfraSec)

**Versão:** 2.0.0  
**Área:** Segurança e Defesa em Profundidade (`security/`)  
**Status:** Vigente  
**Classificação de Risco:** R3/R4  

---

## 1. Princípios de Segurança em Infraestrutura como Código (IaC)

Toda definição de infraestrutura gerenciada ou gerada por agentes de inteligência artificial (Terraform, OpenTofu, CloudFormation, Ansible, manifests Kubernetes) deve ser declarativa, versionada, imutável e auditada antes da aplicação.

Agentes de IA são proibidos de provisionar infraestrutura de produção diretamente via comandos de console de nuvem sem que o código correspondente esteja aprovado em repositório e submetido a pipeline de CI/CD.

---

## 2. Endurecimento de Contêineres (*Container Hardening*)

Ao estruturar `Dockerfile` ou configurações de orquestração (Docker Compose, Kubernetes):

### 2.1 Diretrizes Obrigatórias para Dockerfiles
1. **Usuário Não-Privilegiado:** Nunca rodar a aplicação como `root`. Criar e utilizar usuário de sistema dedicado:
   ```dockerfile
   # Padrão seguro obrigatório
   RUN groupadd -r appuser && useradd -r -g appuser -u 10001 appuser
   USER appuser
   ```
2. **Imagens Base Mínimas e Confiáveis:**
   - Priorizar imagens *Distroless* (GoogleContainerTools/distroless) ou imagens oficiais mínimas (`alpine`, `debian-slim`).
   - Evitar imagens completas de SO (`ubuntu:latest`) contendo compiladores, gerenciadores de pacotes desnecessários ou ferramentas de depuração em produção.
   - Fixar digests de imagem (`sha256:...`) ou tags imutáveis específicas de versão (proibido usar `:latest` em produção).
3. **Multi-Stage Builds:** Separar rigorosamente o estágio de compilação (*build stage*) do estágio de execução (*runtime stage*), garantindo que ferramentas de compilação, códigos-fonte intermediários e chaves temporárias não façam parte da imagem final.
4. **Sistema de Arquivos Somente-Leitura (*Read-Only Root Filesystem*):** Montar o container com `read_only: true`, permitindo escrita apenas em diretórios temporários efêmeros montados via `tmpfs` quando estritamente indispensável.

---

## 3. Diretrizes de Segurança em Kubernetes (K8s)

Todo pod ou deployment configurado em Kubernetes deve definir um `securityContext` restritivo:

```yaml
spec:
  securityContext:
    runAsNonRoot: true
    runAsUser: 10001
    runAsGroup: 10001
    fsGroup: 10001
    seccompProfile:
      type: RuntimeDefault
  containers:
    - name: api-service
      image: registry.example.com/api-service:2.0.0@sha256:...
      securityContext:
        allowPrivilegeEscalation: false
        readOnlyRootFilesystem: true
        capabilities:
          drop:
            - ALL
      resources:
        limits:
          cpu: "1000m"
          memory: "512Mi"
        requests:
          cpu: "100m"
          memory: "128Mi"
```

---

## 4. Segmentação de Rede e Isolamento de Nuvem

1. **Topologia de VPC Segura:**
   - Separar ambientes em sub-redes públicas (exclusivamente para Ingress / Load Balancers) e sub-redes privadas (para aplicações, microsserviços e bancos de dados).
   - Bancos de dados e instâncias de processamento jamais devem possuir endereços IP públicos roteáveis pela internet.
2. **Filtragem de Tráfego de Saída (*Egress Filtering*):**
   - Restringir conexões originadas de dentro dos contêineres/servidores para a internet.
   - Bloquear chamadas de saída para destinos não mapeados, prevenindo que um agente comprometido por injeção realize exfiltração de dados para servidores de comando e controle (C2).
3. **Eliminação de Portas Administrativas Abertas:**
   - Proibido expor portas 22 (SSH), 3389 (RDP) ou interfaces administrativas diretamente para `0.0.0.0/0`.
   - Acesso operacional deve utilizar soluções seguras com autenticação multifator (MFA): AWS Systems Manager Session Manager, GCP Identity-Aware Proxy (IAP) ou VPNs com mTLS e SSO corporativo.

---

## 5. Web Application Firewall (WAF) e Proteção contra DDoS

- Toda aplicação voltada para a internet deve operar atrás de um WAF (ex.: Cloudflare, AWS WAF, Fastly).
- Ativar conjuntos de regras gerenciadas:
  - Proteção contra OWASP Top 10.
  - Bloqueio de tráfego de IPs maliciosos conhecidos (IP Reputation).
  - Rate limiting agressivo em rotas de autenticação e recuperação de credenciais.
