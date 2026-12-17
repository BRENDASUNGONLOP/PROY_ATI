
using ATI.API.Services;
using ATI.API.Models.Confidente;
using Xunit;
using System.Net;

namespace ATI.API.Tests;

public class ConfidenteDigitalServiceTests
{
    [Fact]
    public async Task PreguntarAsync_CuandoFallaLaConexion_LanzaHttpRequestException()
    {
        // Arrange
        var handler = new ConnectionErrorHandler();
        var client = new HttpClient(handler)
        {
            BaseAddress = new Uri("http://localhost:8000")
        };

        var factory = new TestHttpClientFactory(client);
        var service = new ConfidenteDigitalService(factory);

        var solicitud = new PreguntaRag
        {
            Pregunta = "¿Qué es Confidente Digital?"
        };

        // Act y Assert
        var excepcion = await Assert.ThrowsAsync<HttpRequestException>(
            () => service.PreguntarAsync(solicitud)
        );

        Assert.Contains("No fue posible comunicarse", excepcion.Message);
    }

    [Fact]
    public async Task PreguntarAsync_CuandoOcurreTimeout_LanzaTimeoutException()
    {
        // Arrange
        var handler = new TimeoutHandler();
        var client = new HttpClient(handler)
{
    BaseAddress = new Uri("http://localhost:8000")
};

        var factory = new TestHttpClientFactory(client);
        var service = new ConfidenteDigitalService(factory);

        var solicitud = new PreguntaRag
        {
            Pregunta = "¿Qué es Confidente Digital?"
        };

        // Act y Assert
        var excepcion = await Assert.ThrowsAsync<TimeoutException>(
            () => service.PreguntarAsync(solicitud)
        );

        Assert.Contains("tardó demasiado", excepcion.Message);
    }
    [Fact]
    public async Task PreguntarAsync_CuandoLaRespuestaEsExitosa_DevuelveRespuestaRag()
    {
        // Arrange
        var json = """
        {
            "pregunta": "¿Qué es Confidente Digital?",
            "respuesta": "Es un asistente académico inteligente.",
            "modelo": "llama3.1",
            "fuentes": []
        }
        """;

        var handler = new SuccessfulResponseHandler(json);

        var client = new HttpClient(handler)
        {
            BaseAddress = new Uri("http://localhost:8000")
        };

        var factory = new TestHttpClientFactory(client);
        var service = new ConfidenteDigitalService(factory);

        var solicitud = new PreguntaRag
        {
            Pregunta = "¿Qué es Confidente Digital?"
        };

        // Act
        var resultado = await service.PreguntarAsync(solicitud);

        // Assert
        Assert.NotNull(resultado);
        Assert.Equal("¿Qué es Confidente Digital?", resultado.Pregunta);
        Assert.Equal("Es un asistente académico inteligente.", resultado.Respuesta);
        Assert.Equal("llama3.1", resultado.Modelo);
        Assert.Empty(resultado.Fuentes);
    }
    [Fact]
    public async Task PreguntarAsync_CuandoLaRespuestaEstaVacia_LanzaInvalidOperationException()
    {
        // Arrange
        var handler = new SuccessfulResponseHandler("null");

        var client = new HttpClient(handler)
        {
            BaseAddress = new Uri("http://localhost:8000")
        };

        var factory = new TestHttpClientFactory(client);
        var service = new ConfidenteDigitalService(factory);

        var solicitud = new PreguntaRag
        {
            Pregunta = "¿Qué es Confidente Digital?"
        };

        // Act y Assert
        var excepcion = await Assert.ThrowsAsync<InvalidOperationException>(
            () => service.PreguntarAsync(solicitud)
        );

        Assert.Contains("respuesta vacía", excepcion.Message);
    }



}

// Simulador de timeout
public class TimeoutHandler : HttpMessageHandler
{
    protected override Task<HttpResponseMessage> SendAsync(
        HttpRequestMessage request,
        CancellationToken cancellationToken)
    {
        throw new TaskCanceledException(
            "Tiempo de espera agotado."
        );
    }
}
// Simulador de error de conexión
public class ConnectionErrorHandler : HttpMessageHandler
{
    protected override Task<HttpResponseMessage> SendAsync(
        HttpRequestMessage request,
        CancellationToken cancellationToken)
    {
        throw new HttpRequestException(
            "Error simulado de conexión."
        );
    }
}public class SuccessfulResponseHandler : HttpMessageHandler
{
    private readonly string _json;

    public SuccessfulResponseHandler(string json)
    {
        _json = json;
    }

    protected override Task<HttpResponseMessage> SendAsync(
        HttpRequestMessage request,
        CancellationToken cancellationToken)
    {
        var response = new HttpResponseMessage(HttpStatusCode.OK)
        {
            Content = new StringContent(
                _json,
                System.Text.Encoding.UTF8,
                "application/json"
            )
        };

        return Task.FromResult(response);
    }
}

// Fábrica HTTP para las pruebas
public class TestHttpClientFactory : IHttpClientFactory
{
    private readonly HttpClient _client;

    public TestHttpClientFactory(HttpClient client)
    {
        _client = client;
    }

    public HttpClient CreateClient(string name)
    {
        return _client;
    }

}
