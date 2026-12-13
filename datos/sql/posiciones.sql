WITH puntos AS (
    SELECT 3 AS victoria, 1 AS empate
),
resultados AS (
    SELECT local AS equipo, goles_local AS gf, goles_visitante AS gc
    FROM partidos
    WHERE goles_local IS NOT NULL
    UNION ALL
    SELECT visitante AS equipo, goles_visitante AS gf, goles_local AS gc
    FROM partidos
    WHERE goles_local IS NOT NULL
),
equipos AS (
    SELECT local AS equipo FROM partidos
    UNION
    SELECT visitante AS equipo FROM partidos
),
tabla AS (
    SELECT e.equipo AS equipo,
        COUNT(r.equipo) AS pj,
        COALESCE(SUM(r.gf > r.gc), 0) AS pg,
        COALESCE(SUM(r.gf = r.gc), 0) AS pe,
        COALESCE(SUM(r.gf < r.gc), 0) AS pp,
        COALESCE(SUM(r.gf), 0) AS gf,
        COALESCE(SUM(r.gc), 0) AS gc
    FROM equipos AS e
    LEFT JOIN resultados AS r ON r.equipo = e.equipo
    GROUP BY e.equipo
)
SELECT t.equipo AS equipo, t.pj AS pj, t.pg AS pg, t.pe AS pe, t.pp AS pp, t.gf AS gf, t.gc AS gc,
    t.gf - t.gc AS dg, t.pg * p.victoria + t.pe * p.empate AS pts
FROM tabla AS t
CROSS JOIN puntos AS p
ORDER BY pts DESC, dg DESC, gf DESC, equipo ASC;
