
import os
import time
import mimetypes
from pathlib import Path
from minio import Minio

BUCKET = "documentos-academicos"
DOCUMENTOS = Path("/documentos")

cliente = Minio(
    "minio:9000",
    access_key=os.environ["MINIO_ROOT_USER"],
    secret_key=os.environ["MINIO_ROOT_PASSWORD"],
    secure=False
)

for intento in range(30):
    try:
        if not cliente.bucket_exists(BUCKET):
            cliente.make_bucket(BUCKET)

        print("MinIO inicializado correctamente.")
        break

    except Exception as error:
        if intento == 29:
            raise

        print(f"Esperando a MinIO: {error}")
        time.sleep(3)

if not DOCUMENTOS.is_dir():
    raise RuntimeError("No existe la carpeta de documentos.")

for archivo in DOCUMENTOS.iterdir():
    if archivo.is_file():
        tipo = mimetypes.guess_type(archivo.name)[0]
        tipo = tipo or "application/octet-stream"

        cliente.fput_object(
            BUCKET,
            archivo.name,
            str(archivo),
            content_type=tipo
        )

        print(f"Documento cargado: {archivo.name}")

print("Carga de documentos completada.")
