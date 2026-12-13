# Revisión: Tabla de posiciones

**Veredicto:** aprobada con observaciones

## Criterios e historias

| ID | Test | Estado |
|---|---|---|
| HU-1 | `tests/test_e2e.py::test_hu1_el_script_muestra_la_tabla_de_posiciones` | Cumple. Corre `liga.py` y verifica la fila 1 completa. |
| CA-1 | `tests/test_posiciones.py::test_ca1_calcula_la_fila_de_un_equipo` | Cumple. La tupla de camba-cua, revisada a mano contra el CSV, da bien. |
| CA-2 | `test_ca2_ordena_por_puntos_diferencia_goles_y_nombre` | Cumple. El orden coincide con el CSV, y camba-cua y mandiyu se desempatan por GF. |
| CA-3 | `test_ca3_ignora_partidos_sin_jugar` | Cumple. Arma su CSV con `tmp_path` y compara la tabla entera. |
| CA-4 | `test_ca4_equipo_sin_partidos_jugados_aparece_en_cero` | Cumple. "c" solo tiene un partido sin jugar y sale todo en 0. |

Decisiones de la spec: se cumplen todas. Puntos 3/1/0, las 9 columnas, el orden, los partidos sin jugar ignorados, el equipo sin partidos en 0, `posiciones(base)` devuelve `list[tuple]` y el script imprime la tabla con el puesto debajo de los goles por fecha.

## Estándares

- Nombres (snake_case, `sql/posiciones.sql`, `test_ca<N>_`, CTE en español: `puntos`, `resultados`, `equipos`, `tabla`): cumple.
- Límites: el SQL tiene 34 líneas (máximo 35), `posiciones` tiene 3 líneas, el anidamiento es de 1 nivel y los archivos quedan por debajo de 150/200 líneas: cumple.
- SQL en mayúsculas, sin `SELECT *`, alias con `AS`: cumple.
- Una cláusula por línea: no cumple en `sql/posiciones.sql:14` y `:16` (SELECT y FROM en la misma línea).
- NULL tratado explícito: cumple a medias. `IS NOT NULL` y `COALESCE` están, pero solo se filtra `goles_local`, no `goles_visitante`.
- Sin números mágicos: cumple. El CTE `puntos` está en `posiciones.sql:1-3`.
- Python: type hints y docstring en `liga.py`, y el formato está solo en `__main__`: cumple.
- Tests: hay estructura Dado/Cuando/Entonces y un solo E2E nuevo: cumple. Pero `test_posiciones.py:21` tiene un `for` (comprensión) dentro del test.
- Alcance: solo se tocó `datos/`, sin dependencias nuevas: cumple.

## Observaciones

- **Bloqueante:** ninguna.
- **Menor:** `posiciones.sql:14,16` tiene dos cláusulas en una línea.
- **Menor:** el refactor que agregó el CTE `puntos` es posterior al E2E. No figura en `tasks.md` ni en `plan.md`, y cambió el SQL después de la prueba humana (T3).
- **Menor:** T3 está marcada, pero en el historial no se puede comprobar el momento: es un paso humano y no deja rastro.
- **Menor:** `test_posiciones.py:21` usa una comprensión con `for` dentro del test.
- **Sugerencia:** hay casos borde sin test. El desempate por nombre no lo ejercita ningún dato. Tampoco está cubierto un partido con un solo gol vacío, y conviene filtrar también `goles_visitante IS NOT NULL`.
- No hay código que exista solo para que pase un test.


## Comentarios para la clase

- Elegí el módulo datos y cambié sus estándares: 35 líneas máximo por consulta, CTE con nombres en español, funciones que devuelven list[tuple] y CSV propio con tmp_path para los casos que el CSV de ejemplo no cubre.
- Las preguntas del agente sacaron a la luz lo que el pedido no decía: puntos, desempates, partidos sin jugar y equipos sin partidos.
- Me olvidé de commitear la spec antes de aprobarla; la commiteé después, separada de los tests y del código, para que el historial siga el orden del flujo.
- El refactor del número mágico se hizo después de la prueba humana y no quedó en tasks.md; el revisor lo marcó bien. La próxima lo pediría antes de dar el OK.
- Al arrancar se me había vencido el login de Claude Code; con /login se resolvió.