
using System.Text.Json.Serialization;

namespace ATI.API.Models.Confidente;

public class RecomendacionesIAResponse
{
    [JsonPropertyName("user_id")]
    public string UserId { get; set; } = string.Empty;

    [JsonPropertyName("modelo")]
    public string Modelo { get; set; } = string.Empty;

    [JsonPropertyName("total_materias_analizadas")]
    public int TotalMateriasAnalizadas { get; set; }

    [JsonPropertyName("recomendaciones")]
    public string Recomendaciones { get; set; } = string.Empty;
}
