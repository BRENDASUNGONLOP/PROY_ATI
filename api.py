
from pathlib import Path
import sqlite3
from fastapi.middleware.cors import CORSMiddleware
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel, Field
from auth_routes import router as auth_router
from auth_service import inicializar_auth
from session_service import inicializar_sesiones
from tutor_service import generar_recomendaciones
from rag.preguntar import responder_con_fuentes


# ==========================================
# CONFIGURACIÓN
# ==========================================

app = FastAPI(
    title="Tutor IA Académico",
    version="0.3.0"
)
# Inicializar tablas de autenticacion
inicializar_auth()
inicializar_sesiones()

# Registrar endpoints de autenticacion
app.include_router(auth_router)

app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://localhost:5173",
        "http://127.0.0.1:5173"
    ],
  allow_credentials=False,
allow_methods=["GET", "POST"],
allow_headers=["Content-Type", "Accept", "Authorization"],
)

RUTA_DB = Path(__file__).resolve().parent / "tutor.db"

MODELO = "llama3.1:8b"


class PreguntaRAG(BaseModel):
    pregunta: str = Field(min_length=1)


# ==========================================
# ESTADO DEL SERVIDOR
# ==========================================

@app.get("/")
def inicio():
    return {
        "mensaje": "Tutor IA funcionando",
        "estado": "activo"
    }


@app.get("/salud")
def salud():
    return {"api": "operativa"}


# ==========================================
# CONSULTA A SQLITE
# ==========================================

def consultar_materias(user_id: str):
    with sqlite3.connect(RUTA_DB) as conn:
        filas = conn.execute(
            """
            SELECT asignatura, nota_final, etapa_final
            FROM materias
            WHERE user_id = ?
              AND nota_final IS NOT NULL
            ORDER BY nota_final ASC
            """,
            (user_id,)
        ).fetchall()

    if not filas:
        raise HTTPException(
            status_code=404,
            detail="No se encontraron materias para este estudiante"
        )

    return filas


# ==========================================
# ANÁLISIS ACADÉMICO
# ==========================================

def analizar_materias(filas):
    reforzamiento = []
    seguimiento = []

    for asignatura, nota, etapa in filas:
        materia = {
            "asignatura": asignatura,
            "calificacion": nota,
            "etapa": etapa
        }

        if nota < 70:
            materia["prioridad"] = "ALTA"
            reforzamiento.append(materia)

        elif nota < 80:
            materia["prioridad"] = "MEDIA"
            reforzamiento.append(materia)

        elif etapa in ("EE", "ETS"):
            materia["prioridad"] = "SEGUIMIENTO"
            seguimiento.append(materia)

    return reforzamiento, seguimiento


# ==========================================
# RECOMENDACIONES ACADÉMICAS
# ==========================================

@app.get("/recomendaciones/{user_id}")
def obtener_recomendaciones(user_id: str):
    filas = consultar_materias(user_id)
    reforzamiento, seguimiento = analizar_materias(filas)

    return {
        "user_id": user_id,
        "total_reforzamiento": len(reforzamiento),
        "total_seguimiento": len(seguimiento),
        "reforzamiento": reforzamiento,
        "seguimiento": seguimiento
    }


# ==========================================
# RECOMENDACIONES CON LLAMA 3.1
# ==========================================

@app.get("/recomendaciones-ia/{user_id}")
def obtener_recomendaciones_ia(user_id: str):
    filas = consultar_materias(user_id)
    reforzamiento, seguimiento = analizar_materias(filas)

    contexto = []

    for materia in reforzamiento:
        contexto.append(
            f"{materia['asignatura']}: "
            f"{materia['calificacion']}, "
            "requiere reforzamiento"
        )

    for materia in seguimiento:
        contexto.append(
            f"{materia['asignatura']}: "
            f"{materia['calificacion']}, "
            "requiere seguimiento"
        )

    if not contexto:
        return {
            "user_id": user_id,
            "modelo": MODELO,
            "total_materias_analizadas": 0,
            "recomendaciones": (
                "No se identificaron materias "
                "que requieran atención."
            )
        }

    try:
        recomendaciones = generar_recomendaciones(contexto)

    except Exception as error:
        print(f"Error al consultar Ollama: {error}", flush=True)

        raise HTTPException(
            status_code=503,
            detail="No fue posible consultar Llama 3.1"
        ) from error

    return {
        "user_id": user_id,
        "modelo": MODELO,
        "total_materias_analizadas": len(contexto),
        "recomendaciones": recomendaciones
    }


# ==========================================
# CONSULTAS RAG CON FUENTES
# ==========================================

@app.post("/rag/preguntar")
def preguntar_rag(datos: PreguntaRAG):
    try:
        resultado = responder_con_fuentes(datos.pregunta)

        return {
            "pregunta": datos.pregunta,
            "respuesta": resultado["respuesta"],
            "modelo": MODELO,
            "fuentes": resultado["fuentes"]
        }

    except Exception as error:
        print(f"Error en RAG: {error}", flush=True)

        raise HTTPException(
            status_code=503,
            detail="No fue posible consultar el sistema RAG"
        ) from error


# ==========================================
# CHAT INTELIGENTE - CONFIDENTE DIGITAL
# ==========================================

from orquestador import responder_chat


class PreguntaChat(BaseModel):
    user_id: str = Field(min_length=1)
    pregunta: str = Field(min_length=1, max_length=2000)


@app.post("/chat")
def chat(datos: PreguntaChat):

    try:
        return responder_chat(
            datos.user_id,
            datos.pregunta
        )

    except ValueError as error:
        raise HTTPException(
            status_code=404,
            detail=str(error)
        ) from error

    except Exception as error:
        print(f"Error en el chat: {error}", flush=True)

        raise HTTPException(
            status_code=503,
            detail="No fue posible procesar la consulta"
        ) from error
