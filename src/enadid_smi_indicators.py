#!/usr/bin/env python3
"""
INEGI ENADID 2018 · Section 8 (Salud Materno Infantil) Indicator Verification
Demonstrates official INEGI denominator exclusion rules and weighted-rate aggregation.
Source: INEGI. Encuesta Nacional de la Dinámica Demográfica (ENADID) 2018.
"""

# Cuadro 8.3: Revisión posparto (excluye 'No sabe' del denominador)
c83_total = 9_715_017
c83_con_rev = 7_808_009
c83_sin_rev = 1_708_552
c83_no_sabe = 198_456
c83_primeros_15d = 6_527_617

denom_83 = c83_total - c83_no_sabe
assert denom_83 == c83_con_rev + c83_sin_rev
pct_con_rev = (c83_con_rev / denom_83) * 100
pct_sin_rev = (c83_sin_rev / denom_83) * 100
pct_15d = (c83_primeros_15d / c83_con_rev) * 100
pct_despues_15d = ((c83_con_rev - c83_primeros_15d) / c83_con_rev) * 100

# Cuadro 8.4: Lactancia materna (incluye 'No especificado' en el denominador)
c84_nacidos_vivos = 8_775_293
c84_con_lact = 8_085_014
c84_sin_lact = 556_355
c84_no_esp = 133_924
assert c84_nacidos_vivos == c84_con_lact + c84_sin_lact + c84_no_esp

pct_con_lact = (c84_con_lact / c84_nacidos_vivos) * 100
pct_sin_lact = (c84_sin_lact / c84_nacidos_vivos) * 100
pct_no_esp_lact = (c84_no_esp / c84_nacidos_vivos) * 100

if __name__ == "__main__":
    print("=== ENADID 2018 · SECCION 8 (SALUD MATERNO INFANTIL) ===")
    print(f"Cuadro 8.3 (Posparto, excl. No sabe = {denom_83:,}):")
    print(f"  Con revision posparto:        {pct_con_rev:.2f}% ({c83_con_rev:,})")
    print(f"  Sin revision posparto:        {pct_sin_rev:.2f}% ({c83_sin_rev:,})")
    print(f"  1ra revision <= 15 dias:      {pct_15d:.2f}% ({c83_primeros_15d:,})")
    print(f"  1ra revision > 15 dias:       {pct_despues_15d:.2f}% ({c83_con_rev - c83_primeros_15d:,})")
    print(f"\nCuadro 8.4 (Lactancia, incl. No especificado = {c84_nacidos_vivos:,}):")
    print(f"  Con lactancia materna:        {pct_con_lact:.2f}% ({c84_con_lact:,})")
    print(f"  Sin lactancia materna:        {pct_sin_lact:.2f}% ({c84_sin_lact:,})")
    print(f"  No especificado:              {pct_no_esp_lact:.2f}% ({c84_no_esp:,})")
