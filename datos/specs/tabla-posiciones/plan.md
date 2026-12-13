# Plan: Tabla de posiciones

**Módulo:** datos
**Spec:** `spec.md`

## Archivo de código
- `sql/posiciones.sql` (toda la lógica). En `liga.py` solo la función `posiciones` que llama a `consultar` y el print, como pide el README.

## Enfoque
- CTE `resultados`: cada partido jugado se desdobla en dos filas (local y visitante) con goles a favor/en contra.
- CTE `equipos`: todos los equipos que aparecen como local o visitante (incluye los que no jugaron).
- CTE `tabla`: LEFT JOIN equipos-resultados, agrega PJ/PG/PE/PP/GF/GC con `COALESCE` a 0; DG y Pts calculados.
- `ORDER BY` pts, dg, gf desc y equipo asc.

## Estándares que aplican
- SQL en mayúscula, CTE con nombre en español, sin `SELECT *`, máximo 35 líneas, NULL tratado explícito.
- Tests `test_ca<N>_...`; CA-3/CA-4 arman su CSV con `tmp_path`.
- Formato de salida solo en `if __name__ == "__main__":`.

## Riesgos y casos borde
- Equipo sin partidos jugados (LEFT JOIN + COALESCE).
- Empates de Pts y DG (camba-cua vs mandiyu se desempatan por GF).
