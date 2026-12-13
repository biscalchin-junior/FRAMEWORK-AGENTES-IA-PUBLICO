"""Confere a "Legenda dos códigos" de um relatório do framework (F-34).

Uso:  py -I scripts/checar_legenda.py <relatorio.md> [<outro.md> ...]
      py -I scripts/checar_legenda.py -          (lê o relatório da entrada padrão, antes de gravar)
      (em Mac/Linux: python3 -I ...)

Confere só presença e forma (escopo do F-34, docs/escopo-f34-legendas-retroativas.md):
  1. todo código usado no relatório (fora das linhas da própria legenda) tem linha na legenda,
     inclusive faixas como "fatos 1 a 5" e "R05 a R09";
  2. nenhum nome da legenda está vazio ou termina em "…" (nome curto não é recorte da descrição).
Não confere se o nome está certo em relação à fonte.

Códigos reconhecidos: fato N; risco R0 a R4 e regra R01 a R99 (com ou sem a palavra antes);
temas T1 a T9; e qualquer código com hífen (A-08, B-12, I-01, ACH-07, F-13, OP-136...).
Código sem hífen fora dessas famílias (ex.: etapas "E4" de um projeto) não é detectado.

Saída: 0 = tudo certo; 1 = algum relatório reprovou; 2 = erro de uso ou de leitura.
Não altera nenhum arquivo."""
import re, sys

# Prefixos de "código com hífen" que são padrões técnicos, não códigos do framework ou do projeto.
NAO_SAO_CODIGOS = {"UTF", "SHA", "ISO", "RFC", "AES", "CVE", "TLS", "HTTP", "ES", "MD", "GPT", "ECMA", "WCAG", "IEC", "NBR"}

SEP = r"\s*(?:a|até|–|—|-)\s*"           # separador de faixa: "1 a 5", "R05–R09"
LISTA = r"(?:\s*(?:,|e|ou)\s*)"          # separador de lista: "6, 7 e 8"

RE_FATOS = re.compile(r"(?<![\w-])[Ff]atos?\s+((?:\*{0,2}\d+\*{0,2})(?:(?:" + SEP + r"|" + LISTA + r")\*{0,2}\d+\*{0,2})*)")
RE_HIFEN = re.compile(r"(?<![\w-])([A-Z]{1,5})-(\d{1,4})(?:" + SEP + r"(?:\1-)?(\d{1,4}))?(?![\w-])")
RE_R = re.compile(r"(?<![\w-])R(\d{1,2})(?:" + SEP + r"R(\d{1,2}))?(?![\w-])")
RE_T = re.compile(r"(?<![\w-])T([1-9])(?:" + SEP + r"T([1-9]))?(?![\w-])")
# Linhas da triagem que citam fatos só pelo número ("**Fatos que determinaram:** 7 (...) e 8 (...)").
RE_ROTULO_FATOS = re.compile(r"\*\*Fatos? (?:que determinaram|decisivo)[^*]*\*\*(.*)", re.I)
RE_FAIXA_NUA = re.compile(r"(?<![\w./:-])([1-9])\s+a\s+([1-9])(?![\w./:-])")
RE_NUM_NU = re.compile(r"(?<![\w./:#-])([1-9])(?![\w./:%-])")

RE_LEGENDA = re.compile(r"^#{1,6}\s+Legenda dos c[oó]digos\s*$", re.I)
RE_TITULO = re.compile(r"^#{1,6}\s")


def faixa(a, b):
    a, b = int(a), int(b)
    return range(a, b + 1) if 0 <= b - a <= 50 else (a, b)


def codigos(texto):
    """Devolve o conjunto de códigos (normalizados) citados no texto."""
    achados = set()
    for m in RE_FATOS.finditer(texto):
        lista = m.group(1).replace("*", "")
        for parte in re.split(LISTA, lista):
            nums = re.split(SEP, parte.strip())
            nums = [n for n in nums if n.isdigit()]
            if len(nums) == 2:
                achados.update(f"fato {n}" for n in faixa(*nums))
            elif nums:
                achados.add(f"fato {int(nums[0])}")
    for m in RE_HIFEN.finditer(texto):
        prefixo, a, b = m.group(1), m.group(2), m.group(3)
        if prefixo in NAO_SAO_CODIGOS:
            continue
        largura = len(a)
        nums = faixa(a, b) if b else [int(a)]
        achados.update(f"{prefixo}-{n:0{largura}d}" for n in nums)
    for m in RE_R.finditer(texto):
        a, b = m.group(1), m.group(2)
        largura = len(a)
        nums = faixa(a, b) if b else [int(a)]
        achados.update(f"R{n:0{largura}d}" for n in nums)
    for m in RE_T.finditer(texto):
        a, b = m.group(1), m.group(2)
        nums = faixa(a, b) if b else [int(a)]
        achados.update(f"T{n}" for n in nums)
    return achados


def fatos_nus(linha):
    """Números de fato citados sem a palavra 'fato' nas linhas de conclusão da triagem."""
    m = RE_ROTULO_FATOS.search(linha)
    if not m:
        return set()
    valor = m.group(1)
    achados = set()
    for a, b in RE_FAIXA_NUA.findall(valor):
        achados.update(f"fato {n}" for n in faixa(a, b))
    achados.update(f"fato {n}" for n in RE_NUM_NU.findall(valor))
    return achados


def entradas_da_linha(linha):
    """Separa uma linha de legenda em (chave, nome). Aceita várias entradas por linha, separadas por ' · '."""
    corpo = re.sub(r"^\s*[-*]\s+", "", linha)
    pares = []
    for seg in re.split(r"\s+·\s+", corpo):
        seg = seg.strip()
        m = re.match(r"^`([^`]+)`\s*(.*)$", seg)
        if m:
            chave, resto = m.group(1), m.group(2)
        else:
            m = re.match(r"^(.+?)(?:\s+[—–-]\s+|:\s+)(.*)$", seg)
            if not m:
                continue
            chave, resto = m.group(1), m.group(2)
        nome = re.sub(r"^\s*(?:[—–:-]\s*)+", "", resto).strip()
        pares.append((chave.strip(), nome))
    return pares


def nome_cortado(nome):
    fim = nome.rstrip(" *_`)")
    return fim.endswith("…") or fim.endswith("...")


def checar(texto):
    linhas = texto.splitlines()
    dentro = False
    tem_legenda = False
    chaves = {}          # código normalizado -> chave como escrita
    cortados, vazios = [], []
    corpo = []
    for linha in linhas:
        if RE_LEGENDA.match(linha):
            dentro, tem_legenda = True, True
            continue
        if dentro and (RE_TITULO.match(linha) or linha.lstrip().startswith("|") or linha.strip() == "---"):
            dentro = False
        if dentro and re.match(r"^\s*[-*]\s+", linha):
            pares = entradas_da_linha(linha)
            if pares:
                for chave, nome in pares:
                    # Chave fora das famílias reconhecidas (ex.: etapas "E1" de um projeto) não entra na conta.
                    for c in codigos(chave):
                        chaves[c] = chave
                    if not nome:
                        vazios.append(chave)
                    elif nome_cortado(nome):
                        cortados.append(chave)
                continue
        corpo.append(linha)
    usados = set()
    for linha in corpo:
        usados |= codigos(linha) | fatos_nus(linha)
    faltam = sorted(usados - set(chaves), key=ordem)
    sobram = sorted(set(chaves) - usados, key=ordem)
    return {"tem_legenda": tem_legenda, "usados": usados, "faltam": faltam, "cortados": cortados,
            "vazios": vazios, "sobram": sobram}


def ordem(c):
    # A largura separa risco (R3) de regra (R03): cada família fica junta na saída.
    m = re.match(r"^(\D*?)[\s-]?(\d+)$", c)
    return (m.group(1), len(m.group(2)), int(m.group(2))) if m else (c, 0, 0)


def resumir(lista):
    """Junta sequências seguidas na saída: R01, R02, R03 -> 'R01 a R03'."""
    saida, i = [], 0
    while i < len(lista):
        j = i
        m = re.match(r"^(.*?)(\d+)$", lista[i])
        while m and j + 1 < len(lista):
            n = re.match(r"^(.*?)(\d+)$", lista[j + 1])
            if not (n and n.group(1) == m.group(1) and len(n.group(2)) == len(m.group(2))
                    and int(n.group(2)) == int(m.group(2)) + (j + 1 - i)):
                break
            j += 1
        if j - i >= 2:
            fim = re.match(r"^.*?(\d+)$", lista[j]).group(1) if lista[j].startswith("fato ") else lista[j]
            saida.append(f"{lista[i]} a {fim}")
        else:
            saida.extend(lista[i:j + 1])
        i = j + 1
    return ", ".join(saida)


def relatar(nome, r):
    reprovou = bool(r["faltam"] or r["cortados"] or r["vazios"]) or (r["usados"] and not r["tem_legenda"])
    if not reprovou:
        print(f"{nome}: OK ({len(r['usados'])} códigos, todos na legenda)")
    else:
        print(f"{nome}: REPROVADO")
        if r["usados"] and not r["tem_legenda"]:
            print("  - sem a seção \"Legenda dos códigos\"")
        if r["faltam"]:
            print(f"  - faltam na legenda ({len(r['faltam'])}): " + resumir(r["faltam"]))
            print("    (uma faixa pode ser explicada numa linha só, ex.: `regras R01–R12` — as 12 regras de conduta do framework)")
        if r["cortados"]:
            print("  - nome cortado com \"…\": " + ", ".join(r["cortados"]))
        if r["vazios"]:
            print("  - nome vazio: " + ", ".join(r["vazios"]))
    if r["sobram"]:
        print("  - aviso (não reprova): na legenda sem uso no relatório: " + resumir(r["sobram"]))
    return reprovou


def main(args):
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8")
    if not args:
        print(__doc__)
        return 2
    algum_reprovou, erro = False, False
    for arq in args:
        try:
            if arq == "-":
                texto, nome = sys.stdin.buffer.read().decode("utf-8-sig"), "(entrada padrão)"
            else:
                with open(arq, encoding="utf-8-sig") as f:
                    texto, nome = f.read(), arq
        except (OSError, UnicodeDecodeError) as e:
            print(f"{arq}: ERRO DE LEITURA ({e})")
            erro = True
            continue
        algum_reprovou |= relatar(nome, checar(texto))
    return 2 if erro else (1 if algum_reprovou else 0)


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
