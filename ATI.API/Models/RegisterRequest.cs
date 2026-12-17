

namespace ATI.API.Models;

public class RegisterRequest
{
    public string Name { get; set; } = string.Empty;

    public string Email { get; set; } = string.Empty;

    public string Contraseña { get; set; } = string.Empty;

    public string? Matricula { get; set; }
}
