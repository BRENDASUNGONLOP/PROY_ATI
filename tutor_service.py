

from rag.cliente_llm import obtener_cliente_llm

MODELO = "llama3.1:8b"


def generar_recomendaciones(contexto):

    if not contexto:
        return "No se identificaron materias que requieran atención."

    materias = "\n".join(contexto)

    instrucciones = """
    Eres un tutor académico universitario especializado en informática.

    Tu objetivo es ayudar al estudiante a mejorar su aprendizaje.

    Reglas:
    1. Responde siempre en español.
    2. Utiliza únicamente las materias y calificaciones proporcionadas.
    3. No inventes datos académicos.
    4. Identifica las materias que requieren reforzamiento.
    5. Sugiere actividades prácticas y concretas.
    6. Da prioridad a las materias con calificaciones más bajas.
    7. Evita comentarios despectivos sobre el rendimiento.
    8. Organiza la respuesta de forma clara y breve.
    9. Finaliza con un plan de estudio de tres pasos.
    """

    cliente = obtener_cliente_llm()

    respuesta = cliente.chat(
        model=MODELO,
        messages=[
            {
                "role": "system",
                "content": instrucciones
            },
            {
                "role": "user",
                "content": (
                    "Analiza estas materias y genera recomendaciones "
                    "académicas personalizadas:\n\n"
                    + materias
                )
            }
        ],
        options={
            "temperature": 0.2,
           "num_predict": 800
        }
    )

    return respuesta["message"]["content"]

