# Plano de Resposta a Incidentes de Segurança da Informação

**Versão:** 2.0.0  
**Área:** Segurança e Defesa em Profundidade (`security/`)  
**Status:** Vigente  
**Classificação de Risco:** R3/R4  

---

## 1. Ciclo de Vida de Resposta a Incidentes

A gestão e resposta a incidentes de segurança cibernética neste framework fundamenta-se nas fases padronizadas do **NIST SP 800-61 Rev. 2**:

```
 ┌─────────────────┐
 │ 1. Preparação   │ (Treinamentos, playbooks, ferramentas prontas)
 └────────┬────────┘
          ▼
 ┌─────────────────┐
 │ 2. Detecção e   │ (Monitoramento, alertas, triagem e classificação)
 │    Análise      │
 └────────┬────────┘
          ▼
 ┌─────────────────┐
 │ 3. Contenção,   │ (Isolamento de nós, bloqueio de credenciais,
 │    Erradicação  │  correção de vulnerabilidades e restauração)
 │    e Recuperação│
 └────────┬────────┘
          ▼
 ┌─────────────────┐
 │ 4. Pós-Incidente│ (Post-mortem sem culpa, lições aprendidas e melhorias)
 └─────────────────┘
```

---

## 2. Níveis de Severidade de Incidentes

| Severidade | Critério de Classificação | SLA de Resposta | Ações Imediatas |
| :--- | :--- | :---: | :--- |
| **SEV-1 (Crítico)** | Vazamento ativo de dados em massa, ransomware, indisponibilidade total de produção ou comprometimento de chaves mestras de nuvem. | **$< 15$ min** | Ativação imediata do comitê de crise, isolamento de infraestrutura, acionamento do DPO/Jurídico. |
| **SEV-2 (Alto)** | Vazamento de credenciais de serviço com acesso a dados confidenciais, agente de IA executando comandos não autorizados de Nível R3/R4. | **$< 1$ hora** | Revogação de credenciais, encerramento da sessão do agente, análise de impacto. |
| **SEV-3 (Médio)** | Tentativa frustrada de prompt injection, vulnerabilidade alta identificada em dependência sem exploração comprovada. | **$< 8$ horas** | Abertura de issue prioritária para correção no sprint. |
| **SEV-4 (Baixo)** | Varreduras comuns de portas na borda, anomalias pontuais sem impacto operacional ou funcional. | **$< 24$ horas** | Registro no log de segurança e monitoramento contínuo. |

---

## 3. Playbooks Operacionais de Contenção

### 3.1 Playbook A: Comprometimento de Agente de IA / Prompt Injection em Execução
1. **Derrubada Imediata (*Kill Switch*):** Encerrar forçadamente a sessão do agente e realizar o encerramento controlado de processos filhos, tarefas em execução ou contêineres no host ou sandbox.
2. **Revogação de Credenciais Temporárias:** Invalidar imediatamente os tokens de API e credenciais transitórias vinculadas àquela sessão de trabalho.
3. **Quarentena do Workspace:** Isolar a cópia de trabalho (*workspace*) para perícia forense antes de qualquer deleção ou checkout.
4. **Inspeção de Saídas:** Auditar os logs de ferramentas (`tool_calls`) para verificar se arquivos foram enviados para a rede ou alterados no disco.

### 3.2 Playbook B: Vazamento de Chaves de API ou Credenciais
1. **Revogar na Origem:** Invalidar a credencial no painel do provedor (OpenAI, Anthropic, AWS, GitHub, etc.).
2. **Emitir Nova Credencial:** Gerar novo segredo e injetar no Secret Manager / CI.
3. **Auditar Histórico de Uso:** Consultar os logs de auditoria do provedor de serviço para checar todas as chamadas realizadas a partir da chave vazada durante o período de exposição.
4. **Sanitizar Histórico:** Caso a chave tenha sido enviada ao Git, reescrever o histórico com ferramentas adequadas (`git-filter-repo`) e forçar atualização das branches protegidas.

---

## 4. Comunicação Institucional e Notificações Legais

Em caso de confirmação de incidente de segurança relevante envolvendo dados pessoais (LGPD, Art. 48):
1. **Notificação à Autoridade Nacional de Proteção de Dados (ANPD):** Elaborar relatório técnico contendo:
   - Natureza dos dados afetados.
   - Informações sobre os titulares envolvidos.
   - Medidas técnicas de proteção e mitigação adotadas.
   - Riscos identificados e ações para reversão de prejuízos.
2. **Comunicação aos Titulares:** Transparência clara e direta aos usuários impactados, orientando medidas de precaução.

---

## 5. Análise Pós-Incidente (*Blameless Post-Mortem*)

Em até 5 dias úteis após o encerramento de qualquer incidente SEV-1 ou SEV-2:
- Conduzir reunião de **Pós-Morte Sem Culpa (*Blameless Post-Mortem*)**, focada nas falhas de processos, sistemas e salvaguardas, e não em penalização individual.
- Documentar:
  - Linha do tempo detalhada (*Timeline* minuto a minuto).
  - Causa raiz (*Root Cause Analysis* via 5 Porquês).
  - O que funcionou bem na resposta e o que falhou.
  - Plano de Ação Preventivo com prazos e responsáveis designados.
