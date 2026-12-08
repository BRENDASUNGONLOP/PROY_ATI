
import tempfile
from pathlib import Path

from rag.conexiones import conectar_minio
from rag.ingestar import procesar_documento


BUCKET = "documentos-academicos"
DOCUMENTO = "REGLAMENTO DE ALUMNOS UMB.pdf"


def main():
    cliente = conectar_minio()

    # Archivo temporal que se elimina al finalizar
    with tempfile.TemporaryDirectory() as carpeta:
        ruta = Path(carpeta) / Path(DOCUMENTO).name

        print(f"Descargando desde MinIO: {DOCUMENTO}")

        cliente.fget_object(
            BUCKET,
            DOCUMENTO,
            str(ruta)
        )

        print("Documento descargado correctamente")

        # Reutilizar la ingesta existente
        procesar_documento(ruta)

    print("Procesamiento desde MinIO finalizado")


if __name__ == "__main__":
    main()
