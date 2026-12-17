using ATI.API.Auth;

namespace ATI.API.Llm;

public static class LlmEndpoints
{
    public static void MapLlmEndpoints(this WebApplication app)
    {
        app.MapPost("/v1/llm/generate",
            async (LlmRequest request,
                   ILlmService llmService,
                   CancellationToken cancellationToken) =>
            {
                if (string.IsNullOrWhiteSpace(request.Question))
                {
                    return Results.BadRequest(
                        new { message = "La pregunta es obligatoria." }
                    );
                }

                var response = await llmService.GenerateAsync(
                    request,
                    cancellationToken
                );

                return Results.Ok(response);
            })
            .WithTags("Inteligencia Artificial")
            .RequireAuthorization(policy =>
                policy.RequireRole(
                    AppRoles.Estudiante,
                    AppRoles.Tutor,

                    AppRoles.Administrador
                ));
    }
}