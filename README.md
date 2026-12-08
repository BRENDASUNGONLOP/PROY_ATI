
# Confidente Digital - Tutor Académico UMB

Sistema de tutoría académica inteligente desarrollado
para la Universidad Mexiquense del Bicentenario.

## Tecnologías

- Python 3.12
- FastAPI
- PostgreSQL y pgvector
- MinIO
- Ollama
- Llama 3.1 8B
- Nomic Embed Text
- Tesseract OCR
- Docker Compose

## Requisitos

- Docker Desktop o Docker Engine con Docker Compose.
- Git.
- Conexión a Internet para la instalación inicial.
- 16 GB de RAM recomendados para pruebas locales.
- 25 GB de almacenamiento libre recomendados.

## Instalación

1. Clonar el repositorio:

    git clone https://github.com/cornelioh493-star/desktop-tutorial.git

2. Entrar al proyecto:

    cd desktop-tutorial

3. Crear el archivo .env.

   Windows PowerShell:

    Copy-Item .env.example .env

   Linux:

    cp .env.example .env

4. Editar .env y establecer credenciales propias
   para PostgreSQL y MinIO.

5. Construir e iniciar los servicios:

    docker compose up -d --build

La primera instalación puede tardar varios minutos
debido a la descarga de imágenes y modelos de IA.

## Verificar los servicios

    docker compose ps -a

Los servicios minio-init y ollama-init deben
finalizar con código 0.

Consultar los registros:

    docker compose logs -f

## Acceso a los servicios

- FastAPI: http://localhost:8000/docs
- Estado de API: http://localhost:8000/salud
- MinIO: http://localhost:9003
- Ollama: http://localhost:11435
- PostgreSQL: localhost:5434

## Cargar documentos

Ingresar a MinIO con las credenciales configuradas
en .env y cargar los documentos en el bucket
documentos-academicos.

Ejecutar la ingesta:

    docker compose exec api python -m rag.ingestar_minio

## Detener el sistema

    docker compose down

Los datos se conservan en volúmenes de Docker.
No utilizar docker compose down -v si se desea
conservar la información.

## Privacidad

El repositorio no incluye credenciales reales,
historiales académicos personales, documentos
privados ni respaldos de bases de datos.

## Estado del proyecto

Prototipo funcional en desarrollo.
La instalación automatizada desde cero está
pendiente de validación integral.
Los datos académicos deben cargarse por separado.
