# ATI.API — Agente Tutor Inteligente

## 1. Descripción del proyecto

ATI (Agente Tutor Inteligente) es un sistema de tutoría inteligente cuyo objetivo es generar guías de estudio personalizadas mediante inteligencia artificial.

Este repositorio contiene el esqueleto inicial de la API REST, desarrollado en ASP.NET Core, con autenticación JWT, autorización por roles e interfaz para la futura integración de un modelo LLM.

## 2. Tecnologías utilizadas

- C#
- ASP.NET Core Web API
- .NET 10
- JWT (JSON Web Tokens)
- ASP.NET Core Authorization
- Swagger / OpenAPI
- Servicio LLM mediante interfaz

## 3. Requisitos previos

- Windows 11 o sistema compatible.
- .NET SDK 10.
- Visual Studio Code.
- Git (para clonar el repositorio).

## 4. Ejecución del proyecto

Abrir una terminal en la carpeta del proyecto y ejecutar:

```bash
dotnet restore
dotnet build
dotnet run
```

La API utiliza la configuración de desarrollo definida en `launchSettings.json`.

Direcciones locales:

- API: http://localhost:5219
- Swagger: http://localhost:5219/swagger
- Health Check: http://localhost:5219/api/health

## 5. Autenticación y autorización

La API utiliza JWT para autenticar usuarios y controlar el acceso a los endpoints.

Roles considerados en las pruebas actuales:

- Estudiante
- Administrador
- Tutor

La estructura también contempla los roles CoordinadorUES y Administrador.

### Endpoints de autenticación

- POST `/v1/auth/register`
- POST `/v1/auth/login`
- POST `/v1/auth/dev-token` (uso exclusivo de desarrollo).

Para acceder a endpoints protegidos se debe enviar el token:

```http
Authorization: Bearer TU_TOKEN_JWT
```

## 6. Endpoint de inteligencia artificial

### Generación de respuestas

**Método:** POST

**Ruta:** `/v1/llm/generate`

Ejemplo de solicitud:

```json
{
  "question": "¿Qué es la programación orientada a objetos?",
  "context": "Estoy estudiando programación",
  "studentId": "123"
}
```

La respuesta actual es provisional:

```json
{
  "answer": "La conexión con Llama todavía no está configurada.",
  "generatedAt": "2026-11-12T04:45:27Z"
}
```

La integración con el modelo Llama está pendiente.

## 7. Estructura principal

- `Auth/`: autenticación, JWT y autorización.
- `Llm/`: interfaz e implementación del servicio LLM y sus endpoints.
- `Models/`: modelos de datos utilizados por la API.
- `Program.cs`: configuración de servicios, autenticación, autorización y middleware.
- `appsettings.json`: configuración general de la aplicación.

## 8. Configuración de seguridad

La clave JWT debe configurarse mediante User Secrets en el entorno de desarrollo.

No se deben compartir ni subir al repositorio:

- Claves JWT.
- Tokens de acceso.
- Contraseñas.
- Credenciales privadas.

El endpoint de generación de tokens de desarrollo no debe habilitarse en producción.

## 9. Estado actual del desarrollo

- [x] Estructura inicial de la API.
- [x] Autenticación JWT.
- [x] Autorización por roles.
- [x] Pruebas de los tres roles.
- [x] Interfaz ILlmService.
- [x] Implementación provisional LlmService.
- [x] Endpoint `/v1/llm/generate`.
- [x] Documentación Swagger/OpenAPI.
- [x] Compilación correcta.
- [ ] Integración real con Llama.
- [ ] Persistencia de usuarios en PostgreSQL.
- [ ] Pruebas automatizadas.

## 10. Objetivo de esta fase

Entregar una API funcional en su estructura base, con autenticación, autorización por roles e interfaz para la futura integración del servicio de inteligencia artificial.