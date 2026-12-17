
using System.Text.Json.Serialization;

namespace ATI.API.Models.Confidente;

public class PreguntaRag
{
    [JsonPropertyName("pregunta")]
    public string Pregunta { get; set; } = string.Empty;
}
