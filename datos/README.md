# Datos: tabla de posiciones

**Pedido:** "Quiero la tabla de posiciones del torneo."

- Datos: `data/partidos.csv` (los goles vacíos son partidos sin jugar).
- Dónde: una consulta nueva `sql/posiciones.sql` y su función en `liga.py`.
- Ejemplo a seguir: `sql/goles_por_fecha.sql` y `tests/test_liga.py`.
- E2E: en `tests/`, marcado con `@pytest.mark.e2e`.

El pedido está incompleto a propósito: descubrí qué falta decidir.

Probar a mano: `python liga.py`

## Tabla de posiciones

`posiciones(base)` en `liga.py` (consulta `sql/posiciones.sql`) devuelve equipo, PJ, PG, PE, PP, GF, GC, DG y Pts.
Suma 3 puntos por victoria y 1 por empate, ignora partidos sin jugar y ordena por Pts, DG, GF y nombre.
Probar: `python liga.py` imprime la tabla debajo de los goles por fecha. Spec: `specs/tabla-posiciones/`.
