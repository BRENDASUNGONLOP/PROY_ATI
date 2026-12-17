
using System.Text.Json.Serialization;

namespace ATI.API.Models.Confidente;

public class RecomendacionesResponse
{
    [JsonPropertyName("user_id")]
    public string UserId { get; set; } = string.Empty;

    [JsonPropertyName("total_reforzamiento")]
    public int TotalReforzamiento { get; set; }

    [JsonPropertyName("total_seguimiento")]
    public int TotalSeguimiento { get; set; }

    [JsonPropertyName("reforzamiento")]
    public List<MateriaRecomendacion> Reforzamiento { get; set; } = [];

    [JsonPropertyName("seguimiento")]
    public List<MateriaRecomendacion> Seguimiento { get; set; } = [];
}

public class MateriaRecomendacion
{
    [JsonPropertyName("asignatura")]
    public string Asignatura { get; set; } = string.Empty;

    [JsonPropertyName("calificacion")]
    public decimal Calificacion { get; set; }

    [JsonPropertyName("etapa")]
    public string? Etapa { get; set; }

    [JsonPropertyName("prioridad")]
    public string? Prioridad { get; set; }
}
