# Acessibilidade (A11y), Semântica Web e Padrões de UX

**Versão:** 2.0.0  
**Área:** Engenharia e Qualidade (`engineering/`)  
**Status:** Vigente  
**Classificação de Risco:** R1/R2  

---

## 1. Princípios de Acessibilidade e Inclusão

A acessibilidade digital não é uma funcionalidade opcional ou acessória; é um requisito de engenharia indispensável que garante o acesso a todas as pessoas, incluindo usuárias com deficiências visuais, motoras, auditivas ou cognitivas.

Todo produto web desenvolvido com apoio deste framework deve atingir o nível **WCAG 2.2 Nível AA** (*Web Content Accessibility Guidelines*).

---

## 2. Semântica HTML e Navegação por Teclado

### 2.1 Uso Rigoroso de Tags Semânticas Nativas
- **Botões vs Links:**
  - `<button>`: Para ações que disparam comandos, alteram estados ou abrem modais.
  - `<a>`: Exclusivamente para navegação entre páginas ou âncoras na mesma página (`href` obrigatório). É proibido utilizar `<a href="#" onClick="...">` simulando botões.
- **Estrutura de Marco (*Landmarks*):** Utilizar `<header>`, `<nav>`, `<main>`, `<aside>` e `<footer>` para que leitores de tela possam saltar seções de forma eficiente.
- **Formulários Acessíveis:** Todo `<input>` deve possuir um `<label>` explicitamente associado via atributo `for`/`id` ou aninhamento direto.

### 2.2 Operabilidade por Teclado
- **Operabilidade Completa:** Todo componente interativo deve ser plenamente operável por teclado, respeitando o padrão de interação semântico esperado para cada tipo de controle (conforme especificações nativas do HTML e práticas WAI-ARIA):
  - **Navegação de Foco:** Deslocamento sequencial entre elementos interativos via `Tab` e `Shift + Tab`.
  - **Links (`<a>`):** Ativados por padrão via tecla `Enter`.
  - **Botões (`<button>`):** Ativados via teclas `Enter` e `Espaço`.
  - **Componentes Compostos e Complexos:** Controles como menus, grupos de abas (*tabs*), *radiogroups*, listas de seleção (*comboboxes*), modais e controles deslizantes (*sliders*) devem suportar as teclas pertinentes ao seu padrão de interação (como setas direcionais para navegação interna, `Escape` para fechamento de sobreposições e `Home`/`End` quando aplicável), sem impor uma lista única de teclas a todos os elementos indistintamente.
- **Foco Visível (*Visible Focus Indicator*):** É expressamente proibido desativar a indicação visual de foco com `outline: none` sem fornecer um estilo substituto evidente (`:focus-visible`).
- **Ordem Lógica de Navegação:** A ordem de tabulação deve coincidir com o fluxo visual e de leitura natural do documento (evitar atributos `tabindex > 0`).

---

## 3. Uso Consciente de Atributos WAI-ARIA

> **Primeira Regra do ARIA:** Se puder utilizar um elemento nativo de HTML com a semântica e comportamento necessários, **não utilize ARIA**.

- Utilizar ARIA apenas para suprir limitações onde o HTML nativo não alcança (ex.: modais customizados, dropdowns complexos e accordions):
  - `aria-expanded="true/false"` para controles expansíveis.
  - `aria-live="polite"` para notificações dinâmicas na interface que devem ser lidas pelo leitor de tela sem interromper a fala atual.
  - `aria-hidden="true"` para ícones meramente decorativos.

---

## 4. Contraste de Cores e Alvos de Toque

1. **Relação Mínima de Contraste (WCAG AA):**
   - Texto comum: Contraste mínimo de **4.5:1** contra a cor de fundo.
   - Texto grande ($\ge 18\text{pt}$ ou $\ge 14\text{pt}$ em negrito) e componentes de interface: Contraste mínimo de **3:1**.
   - Nunca transmitir informações exclusivamente por meio de cor (ex.: indicar erros apenas mudando o texto para vermelho sem um ícone ou mensagem textual explicativa).
2. **Dimensionamento de Alvos Interativos e de Toque (`CSS pixels`):**
   - **Requisito Normativo WCAG 2.2 Nível AA (Critério 2.5.8 — *Target Size Minimum*):** Alvos de ponteiro devem possuir área mínima de **$24 \times 24\text{ CSS pixels}$**, observadas as exceções normativas oficiais (como espaçamento equivalente ao redor de alvos menores, links inline contidos dentro de frases ou blocos de texto, controles nativos cujo tamanho é determinado pelo *user-agent*/navegador e apresentações onde um tamanho específico é essencial).
   - **Referência WCAG 2.2 Nível AAA (Critério 2.5.5 — *Target Size Enhanced*) e Recomendação Ergonômica Mobile:** A dimensão de **$44 \times 44\text{ CSS pixels}$** corresponde ao nível AAA da WCAG 2.2 e permanece como **recomendação ergonômica** para controles primários de toque (como botões de ação principais, barras de navegação mobile e ícones isolados), não devendo ser tratada como exigência universal de nível AA nem imposta a links inline ou controles nativos.
   - **Unidade de Medida:** As dimensões de acessibilidade devem ser especificadas e verificadas em **`CSS pixels`**, nunca confundidas com pixels físicos de hardware da tela.

---

## 5. Os 4 Estados Essenciais de Interface (UX)

Todo componente de listagem, consulta de dados ou ação assíncrona deve prever e implementar visualmente quatro estados distintos:

```
┌────────────────────────────────────────────────────────┐
│             OS 4 ESTADOS OBRIGATÓRIOS DE UI            │
└───────────────────────────┬────────────────────────────┘
                            │
      ┌──────────────┬──────┴───────┬──────────────┐
      ▼              ▼              ▼              ▼
┌───────────┐  ┌───────────┐  ┌───────────┐  ┌───────────┐
│  Loading  │  │   Empty   │  │   Error   │  │  Success  │
│  (Carga)  │  │  (Vazio)  │  │  (Falha)  │  │ (Sucesso) │
└───────────┘  └───────────┘  └───────────┘  └───────────┘
```

1. **Loading State:** Esqueletos de interface (*Skeleton Screens*) ou spinners com `aria-busy="true"` indicando que a carga está em andamento.
2. **Empty State:** Orientação amigável quando não houver dados ("Você ainda não possui pedidos cadastrados. Clique aqui para criar seu primeiro pedido.").
3. **Error State:** Mensagem de erro clara na linguagem do usuário, com ação objetiva de recuperação (botão "Tentar Novamente").
4. **Success State:** Exibição clara e acessível do resultado positivo da operação.
