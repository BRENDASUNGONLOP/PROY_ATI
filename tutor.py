
import sqlite3
from pathlib import Path

import ollama
import historial_lib as hl


BASE_DIR = Path(__file__).resolve().parent
RUTA_PDF = BASE_DIR / "historial.pdf"
RUTA_DB = BASE_DIR / "tutor.db"

MODELO = "llama3.1:8b"


def preguntar(pregunta, perfil):
    """Consulta a Ollama usando el perfil académico."""

    respuesta = ollama.chat(
        model=MODELO,
        options={
            "temperature": 0,
            "num_ctx": 8192
        },
        messages=[
            {
                "role": "system",
                "content": """
Eres un tutor académico universitario.

Reglas:
- Utiliza únicamente los datos proporcionados.
- No inventes materias ni calificaciones.
- Respeta las prioridades calculadas por Python.
- Distingue reforzamiento de seguimiento.
- No clasifiques materias como reprobadas sin evidencia.
- No atribuyas dificultades específicas sin evidencia.
- Recomienda estrategias prácticas.
- Responde en español, de forma clara y breve.
"""
            },
            {
                "role": "user",
                "content": (
                    f"INFORMACIÓN ACADÉMICA:\n{perfil}\n\n"
                    f"PREGUNTA:\n{pregunta}"
                )
            }
        ]
    )

    return respuesta["message"]["content"]


def main():

    if not RUTA_PDF.exists():
        print(f"No se encontró el archivo: {RUTA_PDF}")
        return

    # Procesar el historial una sola vez
    user_id, carrera, materias = hl.procesar_historial(
        str(RUTA_PDF)
    )

    with sqlite3.connect(RUTA_DB) as conn:

        hl.guardar(conn, user_id, carrera, materias)

        print(f"Guardadas {len(materias)} materias")

        # Análisis realizado por Python
        debilidades = hl.resumen_debilidades(conn, user_id)

        reforzamiento = []
        seguimiento = []
        otras = []

        for linea in debilidades.splitlines():

            if (
                "Prioridad: ALTA" in linea
                or "Prioridad: MEDIA" in linea
            ):
                reforzamiento.append(linea)

            elif "Prioridad: SEGUIMIENTO" in linea:
                seguimiento.append(linea)

            elif linea.startswith("- "):
                otras.append(linea)

    # Mostrar resultados
    print("\n========== ANÁLISIS ACADÉMICO ==========")

    print("\nMATERIAS QUE REQUIEREN REFORZAMIENTO:")

    if reforzamiento:
        for materia in reforzamiento:
            print(materia)
    else:
        print("No se identificaron materias.")

    print("\nMATERIAS EN SEGUIMIENTO:")

    if seguimiento:
        for materia in seguimiento:
            print(materia)
    else:
        print("No se identificaron materias.")

    if otras:
        print("\nOTRAS MATERIAS IDENTIFICADAS:")
        for materia in otras:
            print(materia)

    # Consultar a Llama 3.1
    print("\n========== RECOMENDACIONES DEL TUTOR ==========\n")

    respuesta = preguntar(
        "¿Qué áreas académicas debería reforzar y "
        "qué estrategias de estudio me recomiendas?",
        debilidades
    )

    print(respuesta)


if __name__ == "__main__":
    main()
