# Políticas de Backup, Recuperação e Continuidade de Negócio (DR)

**Versão:** 2.0.0  
**Área:** Segurança e Defesa em Profundidade (`security/`)  
**Status:** Vigente  
**Classificação de Risco:** R3/R4  

---

## 1. Princípios de Continuidade e Resiliência de Dados

A salvaguarda de dados e a garantia de continuidade de negócios dependem de rotinas de cópia de segurança confiáveis, isoladas e periodicamente testadas.

Um backup que nunca foi restaurado e validado deve ser considerado inexistente para fins de governança.

---

## 2. A Regra 3-2-1 de Backups

Todos os sistemas em produção devem aderir compulsoriamente à regra 3-2-1:

```
[ DADOS ORIGINAIS EM PRODUÇÃO ]
              │
              ├──► Cópia 1 (Local / Snapshot de alta velocidade para restauração imediata)
              │
              ├──► Cópia 2 (Mídia/Serviço distinto: ex.: armazenamento de objetos dedicado S3/GCS)
              │
              └──► Cópia 3 (Offsite / Nuvem distinta ou Região geográfica isolada com Air-Gap)
```

1. **3 Cópias dos Dados:** Uma original em produção e duas réplicas independentes.
2. **2 Tipos de Armazenamento Diferentes:** Evitar depender da mesma tecnologia de disco ou volume.
3. **1 Cópia Fora do Site (*Offsite*):** Em região de nuvem distinta ou provedor alternativo, garantindo sobrevivência em caso de desastre geográfico ou queda global do provedor primário.

---

## 3. Métricas Fundamentais: RPO e RTO

Todo projeto gerenciado sob este framework deve definir formalmente em seu catálogo de arquitetura:

| Métrica | Definição | Meta Padrão Recomendada |
| :--- | :--- | :--- |
| **RPO (Recovery Point Objective)** | Volume máximo aceitável de perda de dados medido em tempo (entre o último backup e a falha). | **$\le 1$ hora** para sistemas de negócio comuns;<br>**$\le 5$ minutos** para sistemas transacionais financeiros (via WAL/Point-In-Time-Recovery). |
| **RTO (Recovery Time Objective)** | Tempo máximo aceitável para restauração dos serviços e retomada da operação após incidente. | **$\le 4$ horas** para ambientes de produção;<br>**$\le 1$ hora** para serviços essenciais de missão crítica. |

---

## 4. Proteção contra Ransomware e Destruição Maliciosa

Para repelir ataques que tentam destruir backups simultaneamente aos dados primários:
1. **Bloqueio de Imutabilidade (*Object Lock / WORM*):** Configurar buckets de backup com bloqueio de exclusão em modo *Compliance* (onde nem mesmo administradores de nuvem possam apagar os arquivos antes do término do período de retenção).
2. **Credenciais Isoladas:** A rotina que grava o backup deve possuir permissão exclusiva de `PutObject`, sem permissão de `DeleteObject` ou `ListBucket`.
3. **Conta de Nuvem Segregada (*Air-Gapped Cloud Account*):** As cópias de desastre devem ser replicadas para uma conta de nuvem separada, com credenciais e IAM totalmente desvinculados da conta de produção.

---

## 5. Testes Periódicos de Restauração (*Drills*)

1. **Rotina Automatizada de Teste de Restauração:**
   - Ao menos mensalmente, um pipeline automatizado deve provisionar uma instância efêmera de banco de dados, restaurar o último snapshot e executar uma bateria de testes de integridade (queries de consistência e contagem de registros).
   - O resultado do teste deve gerar registro auditável de sucesso ou falha.
2. **Simulação Anual de Desastre (*Disaster Recovery Game Day*):**
   - Execução prática de recuperação de desastres com a equipe técnica para simular perda de infraestrutura e validar a documentação de procedimentos operacionais.
