
from pathlib import Path
import mimetypes
from rag.cliente_llm import obtener_cliente_llm
import ollama
import pymupdf
import pytesseract
from PIL import Image

from rag.conexiones import conectar_postgres, conectar_minio

import os
import pytesseract

pytesseract.pytesseract.tesseract_cmd = os.getenv(
    "TESSERACT_CMD",
    "tesseract"
)
# ==========================================
# CONFIGURACIÓN
# ==========================================

BASE_DIR = Path(__file__).resolve().parent
CARPETA_DOCUMENTOS = BASE_DIR / "documentos"

BUCKET = "documentos-academicos"
MODELO_EMBEDDINGS = "nomic-embed-text"


# ==========================================
# EXTRACCIÓN DE TEXTO
# ==========================================


def extraer_texto(ruta):
    ruta = Path(ruta)

    if ruta.suffix.lower() == ".txt":
        texto = ruta.read_text(encoding="utf-8-sig")
        return [(None, texto)]

    if ruta.suffix.lower() == ".pdf":
        resultados = []

        with pymupdf.open(ruta) as pdf:
            total = len(pdf)

            for numero, pagina in enumerate(pdf, start=1):
                texto = pagina.get_text().strip()

                # Si no tiene texto, aplicar OCR
                if not texto:
                    print(f"OCR página {numero}/{total}")

                    pix = pagina.get_pixmap(
                        matrix=pymupdf.Matrix(2, 2),
                        colorspace=pymupdf.csRGB,
                        alpha=False
                    )

                    imagen = Image.frombytes(
                        "RGB",
                        (pix.width, pix.height),
                        pix.samples
                    )

                    texto = pytesseract.image_to_string(
                        imagen,
                        lang="spa"
                    ).strip()

                if texto:
                    resultados.append((numero, texto))

        return resultados

    return []


# ==========================================
# DIVISIÓN EN FRAGMENTOS
# ==========================================

def dividir_texto(texto, tamano=800, solapamiento=100):
    if tamano <= 0 or not 0 <= solapamiento < tamano:
        raise ValueError("Tamaño o solapamiento no válido")

    texto = " ".join(texto.split())

    if not texto:
        return []

    fragmentos = []
    paso = tamano - solapamiento

    for inicio in range(0, len(texto), paso):
        fragmento = texto[inicio:inicio + tamano]

        if fragmento:
            fragmentos.append(fragmento)

        if inicio + tamano >= len(texto):
            break

    return fragmentos


# ==========================================
# PROCESAMIENTO DE DOCUMENTOS
# ==========================================

def procesar_documento(ruta):
    print(f"Procesando: {ruta.name}")

    paginas = extraer_texto(ruta)
    fragmentos_con_pagina = []

    for numero_pagina, texto in paginas:
        for fragmento in dividir_texto(texto):
            fragmentos_con_pagina.append(
                (numero_pagina, fragmento)
            )

    fragmentos = [
        fragmento
        for _, fragmento in fragmentos_con_pagina
    ]

    if not fragmentos:
        print("El documento no contiene texto extraíble")
        return

    # Guardar documento original en MinIO
    cliente_minio = conectar_minio()

    tipo = (
        mimetypes.guess_type(ruta.name)[0]
        or "application/octet-stream"
    )

    cliente_minio.fput_object(
        BUCKET,
        ruta.name,
        str(ruta),
        content_type=tipo
    )

    print("Documento almacenado en MinIO")

    # Generar embeddings con Ollama
    vectores = obtener_cliente_llm().embed(
    model=MODELO_EMBEDDINGS,
    input=fragmentos
)["embeddings"]

    if len(vectores) != len(fragmentos):
        raise ValueError("Cantidad de embeddings incorrecta")

    if any(len(vector) != 768 for vector in vectores):
        raise ValueError("Dimensiones de embedding incorrectas")

    # Guardar fragmentos en PostgreSQL
    with conectar_postgres() as conexion:
        with conexion.cursor() as cursor:

            cursor.execute(
                """
                DELETE FROM documentos_vectoriales
                WHERE documento = %s
                """,
                (ruta.name,)
            )

            for (pagina, fragmento), vector in zip(
                fragmentos_con_pagina, vectores
            ):
                vector_sql = "[" + ",".join(
                    str(valor) for valor in vector
                ) + "]"

                cursor.execute(
                    """
                    INSERT INTO documentos_vectoriales
                        (documento, pagina, contenido, embedding)
                    VALUES (%s, %s, %s, %s::vector)
                    """,
                    (ruta.name, pagina, fragmento, vector_sql)
                )

    print(
        f"Guardados {len(fragmentos)} "
        "fragmentos en PostgreSQL"
    )


# ==========================================
# EJECUCIÓN PRINCIPAL
# ==========================================

def main():
    if not CARPETA_DOCUMENTOS.exists():
        print("No existe la carpeta de documentos")
        return

    archivos = sorted(
        archivo
        for archivo in CARPETA_DOCUMENTOS.iterdir()
        if archivo.is_file()
        and archivo.suffix.lower() in (".txt", ".pdf")
    )

    if not archivos:
        print("No hay documentos para procesar")
        return

    for archivo in archivos:
        procesar_documento(archivo)

    print("Ingesta finalizada")


if __name__ == "__main__":
    main()

