from liga import cargar, posiciones

ENCABEZADO = "fecha,local,visitante,goles_local,goles_visitante\n"


def armar_csv(tmp_path, filas):
    ruta = tmp_path / "partidos.csv"
    ruta.write_text(ENCABEZADO + filas, encoding="utf-8")
    return ruta


def test_ca1_calcula_la_fila_de_un_equipo():
    tabla = posiciones(cargar())

    assert ("camba-cua", 2, 1, 1, 0, 4, 3, 1, 4) in tabla


def test_ca2_ordena_por_puntos_diferencia_goles_y_nombre():
    tabla = posiciones(cargar())

    assert [fila[0] for fila in tabla] == [
        "boca-unidos", "sportivo", "camba-cua", "mandiyu",
        "alvear", "boca", "river", "curupay",
    ]


def test_ca3_ignora_partidos_sin_jugar(tmp_path):
    ruta = armar_csv(tmp_path, "1,a,b,2,0\n2,b,a,,\n")

    tabla = posiciones(cargar(ruta))

    assert tabla == [("a", 1, 1, 0, 0, 2, 0, 2, 3), ("b", 1, 0, 0, 1, 0, 2, -2, 0)]


def test_ca4_equipo_sin_partidos_jugados_aparece_en_cero(tmp_path):
    ruta = armar_csv(tmp_path, "1,a,b,1,1\n2,c,a,,\n")

    tabla = posiciones(cargar(ruta))

    assert ("c", 0, 0, 0, 0, 0, 0, 0, 0) in tabla
