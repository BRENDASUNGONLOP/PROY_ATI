
import sys
import ollama

from rag.conexiones import conectar_postgres


MODELO = "nomic-embed-text"


def buscar_documentos(pregunta, limite=3):
    respuesta = ollama.embed(
        model=MODELO,
        input=pregunta
    )

    vector = respuesta["embeddings"][0]

    if len(vector) != 768:
        raise ValueError("Dimensiones incorrectas")

    vector_sql = "[" + ",".join(
        str(valor) for valor in vector
    ) + "]"

    with conectar_postgres() as conexion:
        with conexion.cursor() as cursor:
            cursor.execute(
                """
                SELECT
                    documento,
                    pagina,
                    contenido,
                    1 - (embedding <=> %s::vector) AS similitud
                FROM documentos_vectoriales
                ORDER BY embedding <=> %s::vector
                LIMIT %s
                """,
                (vector_sql, vector_sql, limite)
            )

            return cursor.fetchall()


def main():
    pregunta = " ".join(sys.argv[1:]).strip()

    if not pregunta:
        pregunta = input("Escribe tu pregunta: ").strip()

    if not pregunta:
        print("Debes escribir una pregunta")
        return

    resultados = buscar_documentos(pregunta)

    if not resultados:
        print("No hay documentos vectorizados")
        return

    print("\nRESULTADOS DE BÚSQUEDA\n")

    for documento, pagina, contenido, similitud in resultados:
        print(f"Documento: {documento}")
        print(f"Página: {pagina if pagina is not None else 'N/A'}")
        print(f"Similitud: {similitud:.4f}")
        print(f"Contenido: {contenido}")
        print("-" * 50)


if __name__ == "__main__":
    main()


def buscar_por_paginas(documento, pagina_inicio, pagina_fin):
    from rag.conexiones import conectar_postgres

    conexion = conectar_postgres()

    try:
        cursor = conexion.cursor()

        cursor.execute("""
            SELECT documento, pagina, contenido
            FROM documentos_vectoriales
            WHERE documento = %s
              AND pagina BETWEEN %s AND %s
            ORDER BY pagina, id
        """, (documento, pagina_inicio, pagina_fin))

        resultados = cursor.fetchall()
        cursor.close()

        return resultados

    finally:
        conexion.close()

import re


def buscar_por_articulo(numero, documento="REGLAMENTO DE ALUMNOS UMB.pdf"):
    from rag.conexiones import conectar_postgres

    conexion = conectar_postgres()

    try:
        cursor = conexion.cursor()

        cursor.execute("""
            SELECT pagina, contenido
            FROM documentos_vectoriales
            WHERE documento = %s
            ORDER BY pagina, id
        """, (documento,))

        fragmentos = cursor.fetchall()
        cursor.close()

    finally:
        conexion.close()

    # Reconstruir el texto por página.
    # Los fragmentos tienen un solapamiento de 100 caracteres.
    paginas = {}

    for pagina, contenido in fragmentos:
        if pagina not in paginas:
            paginas[pagina] = contenido
        else:
            anterior = paginas[pagina]
            solapamiento = 0

            for n in range(min(150, len(anterior), len(contenido)), 0, -1):
                if anterior.endswith(contenido[:n]):
                    solapamiento = n
                    break

            paginas[pagina] += contenido[solapamiento:]

    texto = ""
    posiciones = []

    for pagina in sorted(paginas):
        inicio = len(texto)
        texto += paginas[pagina] + "\n"
        posiciones.append((inicio, len(texto), pagina))

    patron = re.compile(
        r"\bArt[ií]culo\s+(\d+)\s*[.°º:;]?",
        re.IGNORECASE
    )

    coincidencias = list(patron.finditer(texto))

    for indice, coincidencia in enumerate(coincidencias):
        if int(coincidencia.group(1)) != int(numero):
            continue

        inicio = coincidencia.start()

        fin = (
            coincidencias[indice + 1].start()
            if indice + 1 < len(coincidencias)
            else len(texto)
        )

        contenido = texto[inicio:fin].strip()

        paginas_articulo = sorted({
            pagina
            for desde, hasta, pagina in posiciones
            if desde < fin and hasta > inicio
        })

        return {
            "documento": documento,
            "articulo": int(numero),
            "contenido": contenido,
            "paginas": paginas_articulo
        }

    return None
