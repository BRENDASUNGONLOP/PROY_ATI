
import os
from pathlib import Path

import psycopg
from minio import Minio
from dotenv import load_dotenv

BASE_DIR = Path(__file__).resolve().parent

# Cargar configuración local.
# Las variables del contenedor tienen prioridad.
load_dotenv(BASE_DIR / ".env")


def conectar_postgres():
    return psycopg.connect(
        host=os.getenv("POSTGRES_HOST", "localhost"),
        port=os.getenv("POSTGRES_PORT", "5434"),
        dbname=os.environ["POSTGRES_DB"],
        user=os.environ["POSTGRES_USER"],
        password=os.environ["POSTGRES_PASSWORD"],
        connect_timeout=10,
    )


def conectar_minio():
    return Minio(
        endpoint=os.getenv(
            "MINIO_ENDPOINT",
            f"localhost:{os.getenv('MINIO_API_PORT', '9002')}"
        ),
        access_key=os.environ["MINIO_ROOT_USER"],
        secret_key=os.environ["MINIO_ROOT_PASSWORD"],
        secure=os.getenv("MINIO_SECURE", "false").lower() == "true",
    )
