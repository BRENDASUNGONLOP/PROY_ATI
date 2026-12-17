
using System.Text.Json.Serialization;

namespace ATI.API.Models.Confidente;

public class RespuestaRag
{
    [JsonPropertyName("pregunta")]
    public string Pregunta { get; set; } = string.Empty;

    [JsonPropertyName("respuesta")]
    public string Respuesta { get; set; } = string.Empty;

    [JsonPropertyName("modelo")]
    public string Modelo { get; set; } = string.Empty;

    [JsonPropertyName("fuentes")]
    public List<FuenteRag> Fuentes { get; set; } = new();
}
