# Política de Segurança — FRAMEWORK-AGENTES-IA

> **Status:** Política Oficial de Segurança do Repositório  
> **Aplicação:** Governança de regras, proteção de dados e integridade de instruções para agentes de IA.

---

## 1. Escopo de Segurança do Framework

Este repositório contém exclusivamente artefatos de governança, orientações técnicas, modelos e regras para agentes de inteligência artificial.

A segurança do framework concentra-se em:
1. **Integridade Normativa:** Prevenir que instruções contidas no repositório induzam agentes a cometer falhas de segurança, violações de escopo ou ações destrutivas não autorizadas.
2. **Defesa contra Prompt Injection:** Garantir que conteúdos externos lidos pelos agentes (*tainted inputs*) não consigam sequestrar o fluxo de execução (*Indirect Prompt Injection*).
3. **Proteção de Segredos e Credenciais:** Proibir de forma absoluta a inclusão, commit ou log de chaves privadas, senhas, tokens de API ou arquivos `.env`.
4. **Respeito aos Guardrails da Plataforma:** Garantir que o repositório reconheça a inviolabilidade das instruções de sistema da ferramenta e das políticas corporativas do host (Nível 0 e Nível 1 da hierarquia).

---

## 2. Como Reportar uma Vulnerabilidade de Segurança

Se você identificar qualquer falha de segurança neste repositório — tal como:
- Regras ou procedimentos que enfraqueçam as defesas de um projeto consumidor;
- Vulnerabilidade de injeção de prompt nos adaptadores ou templates;
- Exposição acidental de dados sensíveis ou caminhos restritos;
- Brechas na cadeia de suprimentos dos validadores;

**Por favor, NÃO abra uma issue pública.**

Envie um relatório privado ao mantenedor do projeto, pelo próprio GitHub:
1. Abra a aba **Security** do repositório.
2. Clique em **Report a vulnerability** (relato privado de vulnerabilidade do GitHub).
3. Use o título `[SECURITY] Vulnerabilidade reportada no FRAMEWORK-AGENTES-IA`.

Se essa opção não estiver disponível, abra uma issue com o título `[SECURITY] Peço um canal privado` **sem nenhum detalhe técnico**, e o mantenedor combinará um canal privado com você.

### Informações Recomendadas no Relatório:
1. Descrição clara da vulnerabilidade identificada.
2. Arquivo e seção afetada.
3. Cenário de reprodução ou exemplo de exploit (ex: payload de prompt injection).
4. Avaliação de severidade e impacto potencial.
5. Recomendação de correção, se houver.

---

## 3. Prazos e Compromisso de Resposta

- **Confirmação de Recebimento:** Até 48 horas úteis.
- **Avaliação Técnica Inicial:** Até 5 dias úteis.
- **Correção e Publicação de Patch:** Proporcional à gravidade do achado (achados críticos em até 72 horas após validação).

---

## 4. Práticas de Segurança em Projetos Consumidores

Projetos de software que utilizam as orientações deste framework devem implementar as políticas detalhadas na área `security/` (Fase 2 da v2.0), cobrindo:
- Sanitização rigorosa contra injeções SQL, XSS e CSRF;
- Isolamento multi-tenant obrigatório (Row-Level Security ou equivalente);
- Gerenciamento de credenciais via Secret Managers e variáveis de ambiente;
- Varredura automatizada contra commits de segredos no histórico Git.
