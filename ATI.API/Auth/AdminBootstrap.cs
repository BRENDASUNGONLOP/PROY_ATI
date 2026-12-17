using ATI.API.Data;
using ATI.API.Models;
using ATI.API.Models.Audit;
using Microsoft.AspNetCore.Identity;

namespace ATI.API.Auth;

public static class AdminBootstrap
{
    public static async Task InicializarAsync(WebApplication app)
    {
        if (!app.Environment.IsDevelopment())
            return;

        if (!app.Configuration.GetValue<bool>("BootstrapAdmin:Enabled"))
            return;

        using var scope = app.Services.CreateScope();

        var userManager = scope.ServiceProvider
            .GetRequiredService<UserManager<ApplicationUser>>();

        var db = scope.ServiceProvider
            .GetRequiredService<ApplicationDbContext>();

        var administradores = await userManager
            .GetUsersInRoleAsync(AppRoles.Administrador);

        if (administradores.Count > 0)
        {
            Console.WriteLine("Ya existe un administrador.");
            return;
        }

        var email = "admin@ati.example";

        var password = app.Configuration["BootstrapAdmin:Password"];

        if (string.IsNullOrWhiteSpace(password))
        {
            throw new InvalidOperationException(
                "Falta la contraseña de inicialización.");
        }

        if (await userManager.FindByEmailAsync(email) is not null)
        {
            throw new InvalidOperationException(
                "El correo del administrador ya está registrado.");
        }

        var usuario = new ApplicationUser
        {
            Name = "Administrador ATI",
            UserName = email,
            Email = email,
            Matricula = null,
            CreatedByUserId = null,
            CreatedAt = DateTime.UtcNow,
            LockoutEnabled = true
        };

        await using var transaction =
            await db.Database.BeginTransactionAsync();

        var resultado = await userManager.CreateAsync(
            usuario,
            password);

        if (!resultado.Succeeded)
        {
            throw new InvalidOperationException(
                string.Join("; ",
                    resultado.Errors.Select(e => e.Description)));
        }

        var rol = await userManager.AddToRoleAsync(
            usuario,
            AppRoles.Administrador);

        if (!rol.Succeeded)
        {
            throw new InvalidOperationException(
                "No se pudo asignar el rol Administrador.");
        }

        db.UserAuditLogs.Add(new UserAuditLog
        {
            PerformedByUserId = null,
            TargetUserId = usuario.Id,
            Action = "USER_CREATED",
            Description = "Administrador inicial creado mediante bootstrap.",
            CreatedAt = DateTime.UtcNow
        });

        await db.SaveChangesAsync();
        await transaction.CommitAsync();

        Console.WriteLine("Administrador inicial creado correctamente.");
    }
}
