#!/usr/bin/env bash
# Instalador dos comandos do framework (Mac / Linux / Git Bash)
#
# Uso (na pasta do framework):
#   bash instalar.sh
#
# Opções:
#   --ferramentas <lista>  Em quais ferramentas instalar: claude, antigravity, codex ou todas, separadas por
#                          vírgula (ex.: --ferramentas claude,codex). Padrão: as que o instalador achar neste
#                          computador (pasta de configuração ou comando da ferramenta).
#   --destino <pasta>      Pasta que faz o papel da sua pasta de usuário. Padrão: $HOME. Útil para testar sem
#                          mexer nas suas ferramentas; com --destino e sem --ferramentas, instala nas três.
#   --forcar               Substitui um comando que já existe e que NÃO foi instalado por este script.
#   --desinstalar          Remove só os comandos que este script instalou, nas três ferramentas.
#
# Onde cada ferramenta lê os comandos (conferido na documentação oficial em 30/11/2026; links em agentes/*.md):
#   Claude Code         <usuário>/.claude/skills
#   Google Antigravity  <usuário>/.gemini/config/skills
#   OpenAI Codex        <usuário>/.agents/skills
#
# O que ele faz: copia cada comando da pasta "skills" do framework para a pasta de comandos de cada ferramenta
# e troca o marcador {{PASTA_DO_FRAMEWORK}} pelo caminho real desta pasta. Para atualizar depois de um
# "git pull", rode de novo. Ele nunca apaga nada além das pastas dos 5 comandos que ele mesmo criou.

set -u

MARCADOR='{{PASTA_DO_FRAMEWORK}}'
ARQUIVO_MARCA='.instalado-pelo-framework'
DESTINO="$HOME"
FERRAMENTAS=""
FORCAR=0
DESINSTALAR=0

# Lugar único dos caminhos de cada ferramenta (se uma ferramenta mudar a pasta numa atualização, mude só aqui).
TODAS="claude antigravity codex"
pasta_de() {
  case "$1" in
    claude) echo ".claude/skills" ;;
    antigravity) echo ".gemini/config/skills" ;;
    codex) echo ".agents/skills" ;;
  esac
}
nome_de() {
  case "$1" in
    claude) echo "Claude Code" ;;
    antigravity) echo "Antigravity" ;;
    codex) echo "Codex" ;;
  esac
}
chamar_de() {
  case "$1" in
    codex) echo '$triagem (ou /skills)' ;;
    *) echo "/triagem" ;;
  esac
}

while [ $# -gt 0 ]; do
  case "$1" in
    --destino)
      if [ $# -lt 2 ]; then echo "Falta o caminho depois de --destino." >&2; exit 1; fi
      DESTINO="$2"; shift 2 ;;
    --ferramentas)
      if [ $# -lt 2 ]; then echo "Falta a lista depois de --ferramentas." >&2; exit 1; fi
      FERRAMENTAS="$2"; shift 2 ;;
    --forcar) FORCAR=1; shift ;;
    --desinstalar) DESINSTALAR=1; shift ;;
    -h|--ajuda) sed -n '2,23p' "$0"; exit 0 ;;
    *) echo "Opção desconhecida: $1 (use --ajuda)" >&2; exit 1 ;;
  esac
done

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ORIGEM="$RAIZ/skills"

if [ ! -d "$ORIGEM" ]; then
  echo "Não achei a pasta 'skills' ao lado deste script. Rode o instalador de dentro da pasta do framework." >&2
  exit 1
fi

# Caminho que será gravado nos comandos. No Git Bash do Windows, vira C:/Users/... (as ferramentas não entendem /c/Users/...).
CAMINHO="$RAIZ"
if command -v cygpath >/dev/null 2>&1; then CAMINHO="$(cygpath -m "$RAIZ")"; fi
# & protegido (no bash 5.2 o & é especial na troca de texto).
ROTULO_CAMINHO="${CAMINHO//&/\\&}"

COMANDOS=()
for d in "$ORIGEM"/*/; do
  [ -f "${d}SKILL.md" ] && COMANDOS+=("$(basename "$d")")
done
if [ ${#COMANDOS[@]} -eq 0 ]; then
  echo "Nenhum comando encontrado em $ORIGEM." >&2
  exit 1
fi

tem_comando() { command -v "$1" >/dev/null 2>&1; }
achar_ferramentas() {
  local achadas=""
  if [ -d "$DESTINO/.claude" ] || tem_comando claude; then achadas="$achadas claude"; fi
  if [ -d "$DESTINO/.gemini/config" ] || [ -d "$DESTINO/.gemini/antigravity" ] || [ -d "$DESTINO/.gemini/antigravity-cli" ] \
     || [ -d "$DESTINO/.gemini/antigravity-ide" ] || tem_comando antigravity || tem_comando agy; then achadas="$achadas antigravity"; fi
  if [ -d "$DESTINO/.codex" ] || tem_comando codex; then achadas="$achadas codex"; fi
  echo "$achadas"
}

ESCOLHIDAS=""
if [ "$DESINSTALAR" -eq 1 ]; then
  ESCOLHIDAS="$TODAS"
elif [ -n "${FERRAMENTAS// /}" ]; then
  for f in $(echo "$FERRAMENTAS" | tr 'A-Z,;' 'a-z  '); do
    if [ "$f" = "todas" ]; then ESCOLHIDAS="$TODAS"; break; fi
    case " $TODAS " in
      *" $f "*) case " $ESCOLHIDAS " in *" $f "*) ;; *) ESCOLHIDAS="$ESCOLHIDAS $f" ;; esac ;;
      *) echo "Ferramenta desconhecida: '$f'. Use claude, antigravity, codex ou todas." >&2; exit 1 ;;
    esac
  done
elif [ "$DESTINO" != "$HOME" ]; then
  ESCOLHIDAS="$TODAS"
else
  ESCOLHIDAS="$(achar_ferramentas)"
  if [ -z "${ESCOLHIDAS// /}" ]; then
    echo "Não achei Claude Code, Antigravity nem Codex neste computador." >&2
    echo "Diga em qual instalar, por exemplo: --ferramentas claude  (ou antigravity, codex, todas)." >&2
    exit 1
  fi
fi

if [ "$DESINSTALAR" -eq 1 ]; then
  for f in $ESCOLHIDAS; do
    base="$DESTINO/$(pasta_de "$f")"
    for c in "${COMANDOS[@]}"; do
      alvo="$base/$c"
      if [ -f "$alvo/$ARQUIVO_MARCA" ]; then
        rm -rf -- "$alvo"
        echo "Removido ($(nome_de "$f")): $c"
      elif [ -e "$alvo" ]; then
        echo "Mantido ($(nome_de "$f"), não foi instalado por este script): $c"
      fi
    done
  done
  exit 0
fi

echo
for f in $ESCOLHIDAS; do
  base="$DESTINO/$(pasta_de "$f")"
  mkdir -p "$base" || { echo "Não consegui criar $base" >&2; exit 1; }
  INSTALADOS=()
  PULADOS=()
  for c in "${COMANDOS[@]}"; do
    alvo="$base/$c"
    if [ -e "$alvo" ] && [ ! -f "$alvo/$ARQUIVO_MARCA" ] && [ "$FORCAR" -eq 0 ]; then
      PULADOS+=("$c")
      continue
    fi
    mkdir -p "$alvo"
    texto="$(cat "$ORIGEM/$c/SKILL.md"; printf x)"
    texto="${texto%x}"
    texto="${texto//"$MARCADOR"/$ROTULO_CAMINHO}"
    printf '%s' "$texto" > "$alvo/SKILL.md"
    printf 'origem: %s\n' "$CAMINHO" > "$alvo/$ARQUIVO_MARCA"
    INSTALADOS+=("$c")
  done
  echo "$(nome_de "$f") ($base)"
  if [ ${#INSTALADOS[@]} -gt 0 ]; then echo "  Instalados: $(IFS=,; echo "${INSTALADOS[*]}" | sed 's/,/, /g')"; fi
  if [ ${#PULADOS[@]} -gt 0 ]; then
    echo "  Pulados (já existiam e não foram instalados por este script): $(IFS=,; echo "${PULADOS[*]}" | sed 's/,/, /g')"
    echo "  Para substituí-los, rode de novo com --forcar (guarde uma cópia antes, se quiser)."
  fi
done
if [ -z "${FERRAMENTAS// /}" ]; then
  FORA=""
  for f in $TODAS; do
    case " $ESCOLHIDAS " in *" $f "*) ;; *) FORA="$FORA, $(nome_de "$f")" ;; esac
  done
  if [ -n "$FORA" ]; then echo "Não instalado em: ${FORA#, } (não achei neste computador; use --ferramentas para escolher)."; fi
fi
echo
echo "Pasta do framework gravada nos comandos: $CAMINHO"
echo "Próximo passo: abra a ferramenta numa pasta de projeto e chame a triagem (reinicie a ferramenta se o comando não aparecer):"
for f in $ESCOLHIDAS; do echo "  $(nome_de "$f"): $(chamar_de "$f")"; done
