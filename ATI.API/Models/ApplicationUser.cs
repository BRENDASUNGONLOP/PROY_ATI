
using Microsoft.AspNetCore.Identity;

namespace ATI.API.Models;

public class ApplicationUser : IdentityUser
{
    public string Name { get; set; } = string.Empty;

    public string? Matricula { get; set; }
    // Usuario que creó esta cuenta
    public string? CreatedByUserId { get; set; }

    // Fecha de creación de la cuenta
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    // Referencia al registro académico del Tutor
    public int? IdTutor { get; set; }

    // Referencia al registro académico del Profesor
    public int? IdMaestro { get; set; }
}
