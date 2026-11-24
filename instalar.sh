#!/usr/bin/env bash
# Instalador dos comandos do framework (Mac / Linux / Git Bash)
#
# Uso (na pasta do framework):
#   bash instalar.sh
#
# Opções:
#   --destino <pasta>   Onde instalar os comandos. Padrão: $HOME/.claude/skills.
#                       Útil para testar sem mexer no seu Claude Code.
#   --forcar            Substitui um comando que já existe e que NÃO foi instalado por este script.
#   --desinstalar       Remove só os comandos que este script instalou.
#
# O que ele faz: copia cada comando da pasta "skills" do framework para a pasta de comandos do Claude Code
# e troca o marcador {{PASTA_DO_FRAMEWORK}} pelo caminho real desta pasta. Para atualizar depois de um
# "git pull", rode de novo. Ele nunca apaga nada além das pastas dos 5 comandos que ele mesmo criou.

set -u

MARCADOR='{{PASTA_DO_FRAMEWORK}}'
ARQUIVO_MARCA='.instalado-pelo-framework'
DESTINO="$HOME/.claude/skills"
FORCAR=0
DESINSTALAR=0

while [ $# -gt 0 ]; do
  case "$1" in
    --destino)
      if [ $# -lt 2 ]; then echo "Falta o caminho depois de --destino." >&2; exit 1; fi
      DESTINO="$2"; shift 2 ;;
    --forcar) FORCAR=1; shift ;;
    --desinstalar) DESINSTALAR=1; shift ;;
    -h|--ajuda) sed -n '2,15p' "$0"; exit 0 ;;
    *) echo "Opção desconhecida: $1 (use --ajuda)" >&2; exit 1 ;;
  esac
done

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ORIGEM="$RAIZ/skills"

if [ ! -d "$ORIGEM" ]; then
  echo "Não achei a pasta 'skills' ao lado deste script. Rode o instalador de dentro da pasta do framework." >&2
  exit 1
fi

# Caminho que será gravado nos comandos. No Git Bash do Windows, vira C:/Users/... (o Claude Code não entende /c/Users/...).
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

if [ "$DESINSTALAR" -eq 1 ]; then
  for c in "${COMANDOS[@]}"; do
    alvo="$DESTINO/$c"
    if [ -f "$alvo/$ARQUIVO_MARCA" ]; then
      rm -rf -- "$alvo"
      echo "Removido: /$c"
    elif [ -e "$alvo" ]; then
      echo "Mantido (não foi instalado por este script): /$c"
    fi
  done
  exit 0
fi

mkdir -p "$DESTINO" || { echo "Não consegui criar $DESTINO" >&2; exit 1; }

INSTALADOS=()
PULADOS=()
for c in "${COMANDOS[@]}"; do
  alvo="$DESTINO/$c"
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
  INSTALADOS+=("/$c")
done

echo
if [ ${#INSTALADOS[@]} -gt 0 ]; then echo "Instalados: ${INSTALADOS[*]}"; fi
if [ ${#PULADOS[@]} -gt 0 ]; then
  echo "Pulados (já existiam e não foram instalados por este script): ${PULADOS[*]}"
  echo "Para substituí-los, rode de novo com --forcar (guarde uma cópia antes, se quiser)."
fi
echo
echo "Pasta do framework gravada nos comandos: $CAMINHO"
echo "Destino dos comandos: $DESTINO"
echo "Próximo passo: abra o Claude Code numa pasta de projeto e digite /triagem (reinicie o Claude Code se o comando não aparecer)."
