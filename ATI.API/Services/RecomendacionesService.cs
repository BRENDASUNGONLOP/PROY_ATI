
using System.Net.Http.Json;
using ATI.API.Models.Confidente;

namespace ATI.API.Services;

public class RecomendacionesService
{
    private readonly HttpClient _httpClient;

    public RecomendacionesService(HttpClient httpClient)
    {
        _httpClient = httpClient;
    }

    // Primera API: recomendaciones por reglas
    public async Task<RecomendacionesResponse?>
        ObtenerRecomendacionesAsync(string userId)
    {
        var id = Uri.EscapeDataString(userId);

        var response = await _httpClient.GetAsync(
            $"/recomendaciones/{id}");

        response.EnsureSuccessStatusCode();

        return await response.Content
            .ReadFromJsonAsync<RecomendacionesResponse>();
    }

    // Segunda API: recomendaciones con inteligencia artificial
    public async Task<RecomendacionesIAResponse?>
        ObtenerRecomendacionesIAAsync(string userId)
    {
        var id = Uri.EscapeDataString(userId);

        var response = await _httpClient.GetAsync(
            $"/recomendaciones-ia/{id}");

        response.EnsureSuccessStatusCode();

        return await response.Content
            .ReadFromJsonAsync<RecomendacionesIAResponse>();
    }
}
