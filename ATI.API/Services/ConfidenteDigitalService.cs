
using System.Net.Http.Json;
using ATI.API.Models.Confidente;

namespace ATI.API.Services;

public class ConfidenteDigitalService
{
    private readonly IHttpClientFactory _httpClientFactory;

    public ConfidenteDigitalService(
        IHttpClientFactory httpClientFactory)
    {
        _httpClientFactory = httpClientFactory;
    }

    public async Task<string> ObtenerSaludAsync()
    {
        var client = _httpClientFactory
            .CreateClient("ConfidenteDigital");

        try
        {
            using var response = await client.GetAsync("/salud");

            if (!response.IsSuccessStatusCode)
            {
                throw new HttpRequestException(
                    $"Confidente Digital respondió HTTP {(int)response.StatusCode}.",
                    null,
                    response.StatusCode
                );
            }

            return await response.Content.ReadAsStringAsync();
        }
        catch (HttpRequestException ex)
            when (ex.StatusCode is null)
        {
            throw new HttpRequestException(
                "No fue posible comunicarse con Confidente Digital.",
                ex
            );
        }
        catch (TaskCanceledException ex)
            when (ex.InnerException is TimeoutException ||
                  !ex.CancellationToken.IsCancellationRequested)
        {
            throw new TimeoutException(
                "Confidente Digital tardó demasiado en responder.",
                ex
            );
        }
    }

    public async Task<RespuestaRag> PreguntarAsync(
        PreguntaRag solicitud)
    {
        var client = _httpClientFactory
            .CreateClient("ConfidenteDigital");

        try
        {
            using var response = await client.PostAsJsonAsync(
                "/rag/preguntar",
                solicitud
            );

            if (!response.IsSuccessStatusCode)
            {
                throw new HttpRequestException(
                    $"Confidente Digital respondió HTTP {(int)response.StatusCode}.",
                    null,
                    response.StatusCode
                );
            }

            var resultado = await response.Content
                .ReadFromJsonAsync<RespuestaRag>();

            return resultado ?? throw new InvalidOperationException(
                "Confidente Digital devolvió una respuesta vacía."
            );
        }
        catch (HttpRequestException ex)
            when (ex.StatusCode is null)
        {
            throw new HttpRequestException(
                "No fue posible comunicarse con Confidente Digital.",
                ex
            );
        }
        catch (TaskCanceledException ex)
            when (ex.InnerException is TimeoutException ||
                  !ex.CancellationToken.IsCancellationRequested)
        {
            throw new TimeoutException(
                "Confidente Digital tardó demasiado en responder.",
                ex
            );
        }
    }
}
