
namespace ATI.API.Models;

public class User
{
    public string Id { get; set; } = Guid.NewGuid().ToString();

    public string Name { get; set; } = string.Empty;

    public string Email { get; set; } = string.Empty;

    public string Contraseña { get; set; } = string.Empty;

    public string Role { get; set; } = "Estudiante";
}
