
import sqlite3
from pathlib import Path

DB = Path(__file__).resolve().parent / "tutor.db"

if DB.exists():
    raise SystemExit("La base ya existe. No se sobrescribira.")

conn = sqlite3.connect(DB)
conn.execute("PRAGMA foreign_keys = ON")

conn.executescript("""
CREATE TABLE alumnos (
    user_id TEXT PRIMARY KEY,
    carrera TEXT
);

CREATE TABLE materias (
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
);
""")

materias = [
    "MATEMATICAS I",
    "PROGRAMACION I",
    "INGLES I",
    "FUNDAMENTOS DE INFORMATICA",
    "ADMINISTRACION",
    "MATEMATICAS II",
    "PROGRAMACION II",
    "INGLES II",
    "BASES DE DATOS",
    "REDES DE COMPUTADORAS"
]

perfiles = {
    "1": [95, 98, 90, 92, 88, 96, 94, 91, 97, 93],
    "2": [72, 75, 70, 82, 78, 74, 85, 71, 76, 79],
    "3": [70, 80, 75, 90, 85, 70, 82, 73, 88, 70],
    "4": [50, 65, 55, 80, 72, 60, 85, 58, 75, 62],
    "5": [95, 72, 70, 88, 65, 78, 92, 74, 85, 70]
}

for user_id, notas in perfiles.items():

    conn.execute(
        "INSERT INTO alumnos VALUES (?, ?)",
        (user_id, "LICENCIATURA EN INFORMATICA")
    )

    for i, nota in enumerate(notas):

        semestre = 1 if i < 5 else 2
        periodo = "2025-1" if semestre == 1 else "2025-2"

        ordinario = nota
        extraordinario = None
        ets = None
        etapa = "O"

        if user_id == "3" and i in (0, 2, 5):
            ordinario = 60
            extraordinario = nota
            etapa = "EE"

        elif user_id in ("3", "5") and i == 9:
            ordinario = 55
            extraordinario = 60
            ets = nota
            etapa = "ETS"

        elif nota < 70:
            ordinario = nota
            extraordinario = nota
            ets = nota
            etapa = "ETS"

        aprobada = int(nota >= 70)
        recursar = int(nota < 70)
        estatus = "APROBADA" if aprobada else "REPROBADA"

        conn.execute("""
            INSERT INTO materias (
                user_id, semestre, periodo, clave,
                asignatura, creditos, o, ee, ets, eq,
                estatus, nota_final, etapa_final,
                aprobada, recursar
            )
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        """, (
            user_id, semestre, periodo,
            f"DEMO{i + 1:03}",
            materias[i], 6,
            ordinario, extraordinario, ets, None,
            estatus, nota, etapa, aprobada, recursar
        ))

conn.commit()

print("Base de demostracion creada:", DB)
print("Alumnos:", conn.execute(
    "SELECT COUNT(*) FROM alumnos"
).fetchone()[0])

print("Materias:", conn.execute(
    "SELECT COUNT(*) FROM materias"
).fetchone()[0])

conn.close()
