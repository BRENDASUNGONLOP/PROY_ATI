# Confidente Digital - Tutor Académico UMB

**Versión: v0.4.0-alpha**

Sistema de tutoría académica inteligente desarrollado para la Universidad Mexiquense del Bicentenario (UMB).

El proyecto busca proporcionar acompañamiento académico personalizado mediante inteligencia artificial, recuperación de información institucional, análisis académico y comunicación entre estudiantes y tutores.

## Arquitectura del sistema

El sistema utiliza una arquitectura modular compuesta por:

- **Frontend Flutter:** interfaces para estudiantes, tutores y administradores.
- **Backend C# / ASP.NET Core:** autenticación, autorización, gestión de usuarios e integración de servicios.
- **Backend Python / FastAPI:** procesamiento de información académica e inteligencia artificial.
- **PostgreSQL y pgvector:** almacenamiento relacional y vectorial.
- **MinIO:** almacenamiento de documentos institucionales.
- **Ollama:** ejecución local de modelos de inteligencia artificial.

## Tecnologías

### Frontend

- Flutter
- Dart
- Material Design
- HTTP REST

### Backend

- C#
- .NET 10
- ASP.NET Core
- Entity Framework Core
- ASP.NET Core Identity
- JWT
- Python 3.12
- FastAPI

### Inteligencia artificial

- Ollama
- Llama 3.1 8B
- Nomic Embed Text
- RAG (Retrieval-Augmented Generation)
- Tesseract OCR

### Infraestructura

- PostgreSQL
- pgvector
- MinIO
- Docker Compose
- Git y GitHub

### Pruebas

- xUnit
- Flutter Analyzer

## Funcionalidades implementadas

### Autenticación y seguridad

- Inicio de sesión conectado al backend.
- Generación y validación de tokens JWT.
- Autenticación mediante ASP.NET Core Identity.
- Autorización por roles.
- Protección de rutas en Flutter.
- Cierre de sesión.
- Registro de usuarios mediante API.
- Auditoría de creación de usuarios.

### Módulo del estudiante

- Panel principal.
- Interfaz de consulta al asistente académico.
- Visualización de horarios.
- Actividades académicas.
- Comprensión lectora.
- Resumen de lecturas.
- Práctica de vocabulario.
- Solicitud de tutorías.
- Visualización del progreso académico.

Algunas interfaces utilizan información de demostración y están pendientes de integración completa.

### Módulo del tutor

- Panel principal.
- Visualización de solicitudes de tutoría.
- Consulta del detalle de solicitudes.
- Interfaz de respuesta a estudiantes.
- Visualización de solicitudes atendidas.

La persistencia de solicitudes y respuestas está pendiente de implementación.

### Módulo del administrador

- Panel administrativo.
- Consulta de usuarios registrados en PostgreSQL.
- Búsqueda y actualización del listado de usuarios.
- Visualización de roles.
- Interfaz de configuración del sistema.
- Acceso restringido mediante autorización por roles.

La edición y eliminación de usuarios, así como la persistencia de configuraciones, están pendientes.

### Inteligencia artificial

- Procesamiento de documentos institucionales.
- Extracción de texto mediante OCR.
- Generación de embeddings.
- Almacenamiento vectorial.
- Recuperación de información mediante RAG.
- Generación de respuestas mediante modelos locales.
- Análisis académico.
- Clasificación de consultas.
- Integración entre los servicios C# y Python.

La integración completa del asistente con las cuentas académicas y la optimización de los tiempos de respuesta continúan en desarrollo.

## Requisitos

- Docker Desktop o Docker Engine con Docker Compose.
- Git.
- Python 3.12.
- SDK de .NET 10.
- Flutter SDK compatible con el proyecto.
- Google Chrome para pruebas web.
- Conexión a Internet para la instalación inicial.
- 16 GB de RAM recomendados.
- 25 GB de almacenamiento libre recomendados.

## Instalación

### 1. Clonar el repositorio

```bash
git clone https://github.com/cornelioh493-star/desktop-tutorial.git
cd desktop-tutorial
git checkout v0.4.0-alpha
```

### 2. Configurar las variables de entorno

Windows PowerShell:

```powershell
Copy-Item .env.example .env
```

Linux:

```bash
cp .env.example .env
```

Editar el archivo `.env` y establecer credenciales propias para PostgreSQL y MinIO.

### 3. Iniciar la infraestructura

```bash
docker compose up -d --build
```

La primera instalación puede tardar varios minutos debido a la descarga de imágenes y modelos de inteligencia artificial.

No iniciar simultáneamente otra infraestructura que utilice los mismos puertos.

### 4. Verificar los contenedores

```bash
docker compose ps -a
```

Los servicios de inicialización de MinIO y Ollama deben finalizar correctamente.

Consultar los registros:

```bash
docker compose logs -f
```

### 5. Configurar el backend C#

Restaurar las dependencias:

```powershell
dotnet restore .\ATI.API\ATI.API.csproj
```

Configurar mediante User Secrets o variables de entorno:

- ConnectionStrings:DefaultConnection
- Jwt:Key
- Jwt:Issuer
- Jwt:Audience
- Jwt:ExpirationMinutes
- Microservices:ConfidenteDigital:BaseUrl

La base de datos de autenticación debe existir previamente y utilizar credenciales propias.

La dirección del microservicio Python debe coincidir con el puerto donde se encuentre ejecutándose.

Restaurar las herramientas de Entity Framework:

```powershell
dotnet tool restore
```

Aplicar las migraciones de autenticación sobre la base de datos ATI previamente configurada:

```powershell
dotnet ef database update --project .\ATI.API\ATI.API.csproj
```

Consultar también la documentación ubicada en `ATI.API/README.md`.

### 6. Ejecutar el backend C#

```powershell
$env:ASPNETCORE_ENVIRONMENT = "Development"
$env:DOTNET_ENVIRONMENT = "Development"

dotnet run --project .\ATI.API\ATI.API.csproj --no-launch-profile --urls "http://127.0.0.1:5219"
```

### 7. Ejecutar Flutter

En una terminal independiente:

```powershell
cd frontend
flutter pub get
flutter run -d chrome --web-port 5173 -t lib/main.dart
```

## Acceso a los servicios

| Servicio | Dirección local |
|---|---|
| Flutter Web | http://localhost:5173 |
| API C# | http://localhost:5219 |
| Swagger C# | http://localhost:5219/swagger |
| FastAPI Docker | http://localhost:8000/docs |
| MinIO | http://localhost:9003 |
| Ollama | http://localhost:11435 |
| PostgreSQL | localhost:5434 |

Durante el desarrollo también se puede ejecutar FastAPI localmente en el puerto 8001, ajustando la configuración del backend C#.

## Cargar documentos institucionales

Ingresar a MinIO con las credenciales configuradas y cargar