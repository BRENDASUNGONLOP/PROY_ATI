
namespace ATI.API.Models.Audit;

public class UserAuditLog
{
    public long Id { get; set; }

    // Usuario que realizó la operación
    public string? PerformedByUserId { get; set; }

    // Usuario sobre el que se realizó la operación
    public string? TargetUserId { get; set; }

    // Tipo de operación
    public string Action { get; set; } = string.Empty;

    // Descripción de la operación
    public string? Description { get; set; }

    // Fecha y hora UTC
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
}
