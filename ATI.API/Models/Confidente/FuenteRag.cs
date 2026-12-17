
using System.Text.Json.Serialization;

namespace ATI.API.Models.Confidente;

public class FuenteRag
{
    [JsonPropertyName("documento")]
    public string Documento { get; set; } = string.Empty;

    [JsonPropertyName("pagina")]
    public int Pagina { get; set; }

    [JsonPropertyName("similitud")]
    public double? Similitud { get; set; }
}
