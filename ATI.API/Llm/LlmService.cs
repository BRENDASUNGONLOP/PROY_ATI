namespace ATI.API.Llm;

public class LlmService : ILlmService
{
    public Task<LlmResponse> GenerateAsync(
        LlmRequest request,
        CancellationToken cancellationToken = default)
    {
        // Integración con Llama pendiente.
        var response = new LlmResponse(
            "La conexión con Llama todavía no está configurada.",
            DateTime.UtcNow
        );

        return Task.FromResult(response);
    }
}