# Privacidade e Conformidade com LGPD / GDPR

**Versão:** 2.0.0  
**Área:** Segurança e Defesa em Profundidade (`security/`)  
**Status:** Vigente  
**Classificação de Risco:** R3/R4  

---

## 1. Escopo e Enquadramento Legal

Este documento estabelece as diretrizes para a proteção de dados pessoais e privacidade no âmbito do framework, em estrita conformidade com a **Lei Geral de Proteção de Dados (LGPD - Lei nº 13.709/2018)** e o **Regulamento Geral sobre a Proteção de Dados (GDPR - Regulamento UE 2016/679)**.

Aplica-se a qualquer processamento de código, logs, bases de dados de teste, conversas e documentação conduzidos por agentes de IA ou equipes de desenvolvimento.

---

## 2. Classificação de Dados

Todo elemento de informação manipulado no ecossistema deve ser formalmente classificado em uma de quatro categorias:

| Classificação | Definição | Exemplos | Tratamento pelo Agente de IA |
| :--- | :--- | :--- | :--- |
| **Pública** | Informações intencionalmente abertas. | Código open source, documentação pública, release notes. | Livre processamento. |
| **Interna** | Dados operacionais sem dados pessoais. | Código proprietário, métricas de performance interna. | Permitido em LLMs empresariais autorizados. |
| **Confidencial** | Estratégia, segredos de negócio e arquitetura crítica. | Regras de negócio restritas, relatórios financeiros internos. | Requer modelo local ou nuvem privada contratada. |
| **Restrita / PII Sensível** | Dados pessoais identificáveis ou sensíveis de pessoas físicas. | CPF, nome, e-mail, biometria, dados de saúde, cartões de crédito. | **Expressamente proibido trafegar em prompts externos.** |

---

## 3. Diretriz de Dados Reais vs Dados Sintéticos

> **Regra Fundamental de Privacidade:**  
> **NUNCA carregar dados reais de produção ou PII em ambientes de desenvolvimento ou no contexto de agentes de IA.**

Para desenvolvimento, homologação, testes de carga e testes unitários:
1. **Dados Sintéticos:** Utilizar geradores de dados aleatórios e fictícios (ex.: bibliotecas Faker, geradores de CPFs matematicamente válidos porém não vinculados a pessoas reais).
2. **Anonimização Irreversível:** Caso seja imperativo espelhar estrutura de produção, aplicar técnicas de anonimização (k-anonimato, perturbação diferencial de ruído ou hash com salt secreto).
3. **Pseudonimização:** Separar identificadores reais da base de trabalho, mantendo a tabela de correlação em ambiente seguro e inacessível aos agentes.

---

## 4. Salvaguardas no Tráfego para Provedores de IA

Ao enviar prompts e trechos de código para modelos de linguagem hospedados por terceiros:
1. **Opt-Out de Treinamento:** Utilizar exclusivamente planos empresariais de API que garantam contratualmente que os dados enviados **não serão utilizados para retreinamento** do modelo base.
2. **Filtro Prévio de PII (*DLP Local*):** Antes de submeter snippets de código ou logs a agentes, aplicar expressões regulares para detectar e bloquear strings no formato de:
   - CPFs: `\d{3}\.\d{3}\.\d{3}-\d{2}`
   - E-mails: `[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}`
   - Telefones, cartões de crédito e endereços físicos.
3. **Substituição de Tokens:** Trocar dados sensíveis por marcadores neutros: `cliente_id: "USR_TEST_001"`, `email: "usuario_exemplo@dominio-ficticio.com"`.

---

## 5. Princípios de Privacidade por Padrão (*Privacy by Design*)

Todo novo módulo de software desenvolvido com auxílio de agentes deve incorporar nativamente:
- **Minimização de Coleta:** Coletar apenas os dados pessoais indispensáveis para a finalidade legítima da funcionalidade.
- **Ciclo de Vida e Expurgo:** Estabelecer rotinas automáticas de expurgo ou anonimização de dados após o término do período de retenção legal.
- **Isolamento de Base Sensível:** Tabelas de dados pessoais sensíveis devem possuir criptografia em repouso e controle de acesso reforçado (*Row-Level Security*).

---

## 6. Atendimento aos Direitos dos Titulares

Os agentes de desenvolvimento devem projetar sistemas que permitam nativamente atender às solicitações de titulares (Art. 18 da LGPD):
- **Confirmação e Acesso:** Endpoints ou rotinas para exportação dos dados do titular em formato interoperável.
- **Retificação e Atualização:** Mecanismo seguro de correção de dados inexatos.
- **Eliminação / Direito ao Esquecimento:** Rotinas de exclusão lógica e definitiva que cascadeiem por todas as réplicas e backups operacionais, sem violar deveres de guarda legal.
