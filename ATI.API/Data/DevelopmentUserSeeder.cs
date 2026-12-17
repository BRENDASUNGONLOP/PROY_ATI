
using ATI.API.Auth;
using ATI.API.Models;
using Microsoft.AspNetCore.Identity;

namespace ATI.API.Data;

public static class DevelopmentUserSeeder
{
    public static async Task SeedAsync(
        IServiceProvider services,
        IConfiguration configuration)
    {
        using var scope = services.CreateScope();

        var userManager = scope.ServiceProvider
            .GetRequiredService<UserManager<ApplicationUser>>();

        var users = new[]
        {
            new
            {
                Name = "Administrador de pruebas",
                Email = "admin@ati.local",
                Password = configuration["DevUsers:AdminPassword"],
                Role = AppRoles.Administrador
            },
            new
            {
                Name = "Tutor de pruebas",
                Email = "tutor@ati.local",
                Password = configuration["DevUsers:TutorPassword"],
                Role = AppRoles.Tutor
            },
            new
            {
                Name = "Estudiante de pruebas",
                Email = "estudiante@ati.local",
                Password = configuration["DevUsers:StudentPassword"],
                Role = AppRoles.Estudiante
            }
        };

        foreach (var item in users)
        {
            if (string.IsNullOrWhiteSpace(item.Password))
                throw new InvalidOperationException(
                    $"Falta configurar la contraseña de {item.Email}.");

            var user = await userManager.FindByEmailAsync(item.Email);

            if (user is null)
            {
                user = new ApplicationUser
                {
                    UserName = item.Email,
                    Email = item.Email,
                    Name = item.Name,
                    EmailConfirmed = true
                };

                var result = await userManager.CreateAsync(
                    user, item.Password);

                if (!result.Succeeded)
                {
                    var errors = string.Join("; ",
                        result.Errors.Select(e => e.Description));

                    throw new InvalidOperationException(
                        $"No se pudo crear {item.Email}: {errors}");
                }
            }

            var roles = await userManager.GetRolesAsync(user);

            if (!roles.Contains(item.Role))
            {
                var result = await userManager.AddToRoleAsync(
                    user, item.Role);

                if (!result.Succeeded)
                {
                    var errors = string.Join("; ",
                        result.Errors.Select(e => e.Description));

                    throw new InvalidOperationException(
                        $"No se pudo asignar {item.Role}: {errors}");
                }
            }
        }
    }
}
