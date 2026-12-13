# Tabla de posiciones

**Módulo:** datos
**Estado:** implementada

## Problema
Se quiere ver la tabla de posiciones del torneo a partir de `data/partidos.csv`.

## Decisiones
- Puntos: 3 victoria, 1 empate, 0 derrota.
- Columnas: equipo, PJ, PG, PE, PP, GF, GC, DG, Pts.
- Orden: Pts desc, DG desc, GF desc, equipo asc.
- Partidos sin jugar (goles vacíos) se ignoran.
- Equipo sin partidos jugados aparece con todo en 0.
- Función `posiciones(base)` en `liga.py` (lista de tuplas); `python liga.py` imprime la tabla con posición debajo de los goles por fecha.

## Historias de usuario

| ID | Como | Quiero | Para |
|---|---|---|---|
| HU-1 | hincha | ver la tabla de posiciones al correr `python liga.py` | saber cómo va cada equipo |

## Criterios de aceptación

| ID | Historia | Dado | Cuando | Entonces |
|---|---|---|---|---|
| CA-1 | HU-1 | el CSV de ejemplo | pido las posiciones | camba-cua tiene `(camba-cua, 2, 1, 1, 0, 4, 3, 1, 4)` |
| CA-2 | HU-1 | el CSV de ejemplo | pido las posiciones | el orden es boca-unidos, sportivo, camba-cua, mandiyu, alvear, boca, river, curupay |
| CA-3 | HU-1 | un CSV con partidos sin jugar | pido las posiciones | esos partidos no suman PJ ni goles |
| CA-4 | HU-1 | un equipo que solo tiene partidos sin jugar | pido las posiciones | aparece con todo en 0 |

## Fuera de alcance
- Filtrar hasta una fecha, desempate por resultado entre sí, formato de tabla elaborado.
