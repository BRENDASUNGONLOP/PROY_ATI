import pymupdf as fitz
import re

UMBRAL = 70
PATRON_CLAVE = r"^[A-Z]{2,4}[- ]?\d{4,5}$"


def parsear_historial(doc):
    materias = []
    for pagina in doc:
        for tabla in pagina.find_tables().tables:
            semestre, columnas = None, {}
            for fila in tabla.extract():
                celdas = [(c or "").strip() for c in fila]
                if celdas[0] == "PERIODO":
                    columnas = {}
                    for pos, nombre in enumerate(celdas):
                        nombre = nombre.replace("\n.", "").strip()
                        if nombre:
                            columnas[nombre] = pos
                    continue
                llenas = [c for c in celdas if c]
                if len(llenas) == 1 and llenas[0].isdigit():
                    semestre = int(llenas[0])
                    continue
                if columnas and celdas[columnas["CLAVE"]]:
                    materias.append({
                        "semestre": semestre,
                        "periodo": celdas[columnas["PERIODO"]] or None,
                        "clave": celdas[columnas["CLAVE"]],
                        "asignatura": celdas[columnas["ASIGNATURA"]],
                        "creditos": celdas[columnas["CRÉD"]],
                        "o": celdas[columnas["O"]] or None,
                        "ee": celdas[columnas["EE"]] or None,
                        "ets": celdas[columnas["ETS"]] or None,
                        "eq": celdas[columnas["EQ"]] or None,
                        "estatus": celdas[columnas["ESTATUS"]],
                    })
    return materias


def nombres_con_espacios(doc):
    nombres = []
    for pagina in doc:
        for b in pagina.get_text("blocks"):
            l = [x.strip() for x in b[4].split("\n") if x.strip()]
            if len(l) >= 3 and re.match(PATRON_CLAVE, l[1]):
                nombres.append(l[2])
            elif len(l) >= 2 and re.match(PATRON_CLAVE, l[0]):
                nombres.append(l[1])
    return nombres


def a_entero(v):
    return int(v) if v else None


def enriquecer(m):
    m = dict(m)
    m["creditos"] = a_entero(m["creditos"])
    for c in ["o", "ee", "ets", "eq"]:
        m[c] = a_entero(m[c])
    m["recursar"] = (m["estatus"] == "NA")
    if m["estatus"] == "NOCURSADA":
        m["nota_final"] = m["etapa_final"] = m["aprobada"] = None
        return m
    etapa, nota = None, None
    for c in ["o", "ee", "ets", "eq"]:
        if m[c] is not None:
            etapa, nota = c.upper(), m[c]
    m["nota_final"], m["etapa_final"] = nota, etapa
    m["aprobada"] = nota is not None and nota >= UMBRAL
    return m


def datos_alumno(doc):
    """Saca matrícula y carrera. NO guarda el nombre."""
    texto = doc[0].get_text()
    mat = re.search(r"MATR[ÍI]CULA\s*\n?\s*(\d+)", texto)
    car = re.search(r"CARRERA\s*\n\s*(.+)", texto)
    if not mat:
        raise ValueError("No encontré la matrícula en el PDF")
    return mat.group(1), (car.group(1).strip() if car else None)



def procesar_historial(ruta_pdf):
    with fitz.open(ruta_pdf) as doc:
        materias = parsear_historial(doc)
        nombres = nombres_con_espacios(doc)

        if len(materias) != len(nombres):
            raise ValueError(
                f"Desfase: {len(materias)} materias "
                f"vs {len(nombres)} nombres"
            )

        for materia, nombre in zip(materias, nombres):
            if materia["asignatura"] != nombre.replace(" ", ""):
                raise ValueError(
                    f"No coincide: {materia['asignatura']} vs {nombre}"
                )

            materia["asignatura"] = nombre

        user_id, carrera = datos_alumno(doc)

    materias = [enriquecer(m) for m in materias]

    return user_id, carrera, materias



def armar_perfil(conn, user_id):
    cur = conn.cursor()
    cur.execute("SELECT ROUND(AVG(nota_final),2), COUNT(*) FROM materias "
                "WHERE user_id=? AND nota_final IS NOT NULL", (user_id,))
    promedio, cursadas = cur.fetchone()
    cur.execute("SELECT COUNT(*) FROM materias WHERE user_id=? AND estatus='NOCURSADA'", (user_id,))
    pendientes = cur.fetchone()[0]

    lineas = [f"Promedio general: {promedio}. Materias cursadas: {cursadas}. Pendientes: {pendientes}.", ""]
    cur.execute("""SELECT semestre, periodo, asignatura, o, ee, ets, nota_final, etapa_final
                   FROM materias WHERE user_id=? ORDER BY id""", (user_id,))
    for sem, per, asig, o, ee, ets, nota, etapa in cur.fetchall():
        if nota is None:
            lineas.append(f"Sem {sem} | {asig} | NO CURSADA")
        else:
            extra = ""
            if etapa in ("EE", "ETS"):
                extra = f" (ordinario {o}, mejoró/aprobó en {etapa})"
            lineas.append(f"Sem {sem} | {per} | {asig} | nota final {nota}{extra}")
    return "\n".join(lineas)


def resumen_debilidades(conn, user_id):
    cur = conn.cursor()

    cur.execute("""
        SELECT asignatura, semestre, nota_final,
               etapa_final, o, ee, ets
        FROM materias
        WHERE user_id = ?
          AND nota_final IS NOT NULL
          AND (
              nota_final < 80
              OR etapa_final IN ('EE', 'ETS')
          )
        ORDER BY
            CASE WHEN nota_final < 70 THEN 0 ELSE 1 END,
            nota_final ASC,
            asignatura ASC
    """, (user_id,))

    filas = cur.fetchall()

    if not filas:
        return "No se identificaron materias con prioridad de reforzamiento."

    lineas = [
        "Materias que requieren atención académica:",
        f"Total identificadas: {len(filas)}"
    ]

    for asignatura, semestre, nota, etapa, o, ee, ets in filas:

        if nota < 70:
            prioridad = "ALTA - No aprobada"
        elif nota < 80:
            prioridad = "MEDIA - Reforzamiento recomendado"
        else:
            prioridad = "SEGUIMIENTO - Aprobada tras otra evaluación"

        lineas.append(
            f"- {asignatura} | Semestre {semestre} | "
            f"Nota final: {nota} | "
            f"Etapa: {etapa} | Prioridad: {prioridad}"
        )

    return "\n".join(lineas)


def guardar(conn, user_id, carrera, materias):
    cur = conn.cursor()

    cur.execute("""
        CREATE TABLE IF NOT EXISTS alumnos (
            user_id TEXT PRIMARY KEY,
            carrera TEXT
        )
    """)

    cur.execute("""
        CREATE TABLE IF NOT EXISTS materias (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            user_id TEXT,
            semestre INTEGER,
            periodo TEXT,
            clave TEXT,
            asignatura TEXT,
            creditos INTEGER,
            o INTEGER,
            ee INTEGER,
            ets INTEGER,
            eq INTEGER,
            estatus TEXT,
            nota_final INTEGER,
            etapa_final TEXT,
            aprobada INTEGER,
            recursar INTEGER,
            FOREIGN KEY (user_id) REFERENCES alumnos(user_id)
        )
    """)

    datos = [
        (
            user_id,
            m["semestre"],
            m["periodo"],
            m["clave"],
            m["asignatura"],
            m["creditos"],
            m["o"],
            m["ee"],
            m["ets"],
            m["eq"],
            m["estatus"],
            m["nota_final"],
            m["etapa_final"],
            m["aprobada"],
            m["recursar"]
        )
        for m in materias
    ]

    try:
        cur.execute(
            "DELETE FROM materias WHERE user_id = ?",
            (user_id,)
        )

        cur.execute(
            "DELETE FROM alumnos WHERE user_id = ?",
            (user_id,)
        )

        cur.execute(
            "INSERT INTO alumnos (user_id, carrera) VALUES (?, ?)",
            (user_id, carrera)
        )

        cur.executemany("""
            INSERT INTO materias (
                user_id, semestre, periodo, clave, asignatura,
                creditos, o, ee, ets, eq, estatus,
                nota_final, etapa_final, aprobada, recursar
            )
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        """, datos)

        conn.commit()

    except Exception:
        conn.rollback()
        raise
