"""Testes da checagem da legenda (F-34).
Uso: py -I scripts/testes/testar_checar_legenda.py   (em Mac/Linux: python3 -I ...)"""
import pathlib, subprocess, sys, unittest

AQUI = pathlib.Path(__file__).resolve().parent
SCRIPT = AQUI.parent / "checar_legenda.py"
sys.dont_write_bytecode = True  # não deixa pasta __pycache__ no repositório
sys.path.insert(0, str(AQUI.parent))
import checar_legenda as cl  # noqa: E402


def rodar(*args, entrada=None):
    r = subprocess.run([sys.executable, "-I", str(SCRIPT), *args], input=entrada,
                       capture_output=True)
    return r.returncode, r.stdout.decode("utf-8")


class TestesChecarLegenda(unittest.TestCase):
    def test_relatorio_certo_passa(self):
        codigo, saida = rodar(str(AQUI / "legenda-certa.md"))
        self.assertEqual(codigo, 0, saida)
        self.assertIn(": OK", saida)

    def test_relatorio_errado_reprova_com_os_motivos(self):
        r = cl.checar((AQUI / "legenda-errada.md").read_text(encoding="utf-8"))
        self.assertEqual(set(r["faltam"]),
                         {"F-13", "fato 1", "fato 2", "fato 3", "fato 4", "fato 5", "fato 8"})
        self.assertEqual(r["cortados"], ["XP-12"])
        codigo, saida = rodar(str(AQUI / "legenda-errada.md"))
        self.assertEqual(codigo, 1, saida)
        self.assertIn("REPROVADO", saida)
        self.assertIn("fato 1 a 5", saida)

    def test_entrada_padrao(self):
        texto = (AQUI / "legenda-errada.md").read_bytes()
        codigo, saida = rodar("-", entrada=texto)
        self.assertEqual(codigo, 1, saida)

    def test_nao_sao_codigos(self):
        self.assertEqual(cl.codigos("B3 por CPF, UTF-8, SHA-256, PERFIS v0.9.0, 2026-11-14, schema.ts:528"), set())

    def test_faixas_e_palavra_antes(self):
        self.assertEqual(cl.codigos("regras R05 a R07"), {"R05", "R06", "R07"})
        self.assertEqual(cl.codigos("risco R3"), {"R3"})
        self.assertEqual(cl.codigos("Fatos 6, 7 e 8"), {"fato 6", "fato 7", "fato 8"})
        self.assertEqual(cl.codigos("A-20 a A-22"), {"A-20", "A-21", "A-22"})

    def test_sem_legenda_reprova(self):
        r = cl.checar("# Relatório\nO fato 7 deu sim.\n")
        self.assertFalse(r["tem_legenda"])
        self.assertEqual(r["faltam"], ["fato 7"])

    def test_varias_entradas_numa_linha(self):
        pares = cl.entradas_da_linha("- `A-01` — orientação · `A-02` — regras adotadas · `B-01` —")
        self.assertEqual(pares, [("A-01", "orientação"), ("A-02", "regras adotadas"), ("B-01", "")])

    def test_arquivo_inexistente(self):
        codigo, saida = rodar(str(AQUI / "nao-existe.md"))
        self.assertEqual(codigo, 2, saida)


if __name__ == "__main__":
    unittest.main(verbosity=2)
