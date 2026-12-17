
using ATI.API.Data;
using ATI.API.Models;
using ATI.API.Models.Audit;
using Microsoft.AspNetCore.Identity;
using System.Net.Mail;
using System.Security.Claims;
using Microsoft.EntityFrameworkCore;

namespace ATI.API.Auth;

public static class AuthEndpoints
{
    public static void MapAuthEndpoints(this WebApplication app)
    {
        var auth = app.MapGroup("/v1/auth")
            .WithTags("Autenticación");

        var users = app.MapGroup("/v1/users")
            .WithTags("Usuarios")
            .RequireAuthorization();

        // REGISTRO DE ESTUDIANTE
        auth.MapPost("/register", (
            RegisterRequest request,
            UserManager<ApplicationUser> userManager,
            ApplicationDbContext db) =>
            RegistrarAsync(
                request,
                AppRoles.Estudiante,
                null,
                userManager,
                db));

        // REGISTRO DE TUTOR
        auth.MapPost("/register/tutor", (
            RegisterRequest request,
            ClaimsPrincipal principal,
            UserManager<ApplicationUser> userManager,
            ApplicationDbContext db) =>
            RegistrarAsync(
                request,
                AppRoles.Tutor,
                principal.FindFirstValue(ClaimTypes.NameIdentifier),
                userManager,
                db))
            .RequireAuthorization(policy =>
                policy.RequireRole(AppRoles.Administrador));

        // REGISTRO DE ADMINISTRADOR
        auth.MapPost("/register/admin", (
            RegisterRequest request,
            ClaimsPrincipal principal,
            UserManager<ApplicationUser> userManager,
            ApplicationDbContext db) =>
            RegistrarAsync(
                request,
                AppRoles.Administrador,
                principal.FindFirstValue(ClaimTypes.NameIdentifier),
                userManager,
                db))
            .RequireAuthorization(policy =>
                policy.RequireRole(AppRoles.Administrador));

        // INICIO DE SESIÓN
        auth.MapPost("/login", async (
            ATI.API.Models.LoginRequest request,
            UserManager<ApplicationUser> userManager,
            SignInManager<ApplicationUser> signInManager,
            JwtService jwtService) =>
        {
            if (string.IsNullOrWhiteSpace(request.Email) ||
                string.IsNullOrWhiteSpace(request.Contraseña))
            {
                return Results.BadRequest(new
                {
                    message = "Correo y contraseña obligatorios."
                });
            }

            var user = await userManager.FindByEmailAsync(
                request.Email.Trim());

            if (user is null)
                return Results.Unauthorized();

            var result = await signInManager.CheckPasswordSignInAsync(
                user,
                request.Contraseña,
                lockoutOnFailure: true);

            if (!result.Succeeded)
                return Results.Unauthorized();

            var roles = await userManager.GetRolesAsync(user);

            if (roles.Count != 1)
                return Results.Forbid();

            var role = roles[0];

            if (role != AppRoles.Estudiante &&
                role != AppRoles.Tutor &&
                role != AppRoles.Administrador)
            {
                return Results.Forbid();
            }

            var token = jwtService.GenerateToken(
                user.Id,
                user.Email!,
                role);

            return Results.Ok(new
            {
                message = "Inicio de sesión correcto.",
                accessToken = token,
                tokenType = "Bearer",
                user = new
                {
                    user.Id,
                    user.Name,
                    user.Email,
                    user.Matricula,
                    Role = role
                }
            });
        });

        // CONSULTAR USUARIO AUTENTICADO
        users.MapGet("/me", async (
            ClaimsPrincipal principal,
            UserManager<ApplicationUser> userManager) =>
        {
            var id = principal.FindFirstValue(
                ClaimTypes.NameIdentifier);

            if (string.IsNullOrWhiteSpace(id))
                return Results.Unauthorized();

            var user = await userManager.FindByIdAsync(id);

            if (user is null)
                return Results.Unauthorized();

            var roles = await userManager.GetRolesAsync(user);

            return Results.Ok(new
            {
                user.Id,
                user.Name,
                user.Email,
                user.Matricula,
                Role = roles.FirstOrDefault()
            });
        });


// LISTADO DE USUARIOS - SOLO ADMINISTRADORES
users.MapGet("", async (
    ApplicationDbContext db,
    CancellationToken cancellationToken) =>
{
    var listado = await (
        from user in db.Users.AsNoTracking()
        join userRole in db.UserRoles
            on user.Id equals userRole.UserId
        join role in db.Roles
            on userRole.RoleId equals role.Id
        orderby user.Name
        select new
        {
            user.Id,
            user.Name,
            user.Email,
            user.Matricula,
            Role = role.Name,
            user.CreatedAt,
            Bloqueado = user.LockoutEnd.HasValue &&
                        user.LockoutEnd.Value > DateTimeOffset.UtcNow
        }
    ).ToListAsync(cancellationToken);

    return Results.Ok(new
    {
        total = listado.Count,
        usuarios = listado
    });
})
.RequireAuthorization(policy =>
    policy.RequireRole(AppRoles.Administrador));


        // PRUEBAS DE AUTORIZACIÓN
        var roleTests = app.MapGroup("/v1/roles")
            .WithTags("Pruebas de roles");

        roleTests.MapGet("/estudiante", () =>
            Results.Ok(new
            {
                message = "Acceso permitido al área de Estudiantes."
            }))
            .RequireAuthorization(policy =>
                policy.RequireRole(AppRoles.Estudiante));

        roleTests.MapGet("/tutor", () =>
            Results.Ok(new
            {
                message = "Acceso permitido al área de Tutores."
            }))
            .RequireAuthorization(policy =>
                policy.RequireRole(AppRoles.Tutor));
    }

    private static async Task<IResult> RegistrarAsync(
        RegisterRequest request,
        string role,
        string? createdBy,
        UserManager<ApplicationUser> userManager,
        ApplicationDbContext db)
    {
        if (string.IsNullOrWhiteSpace(request.Name) ||
            string.IsNullOrWhiteSpace(request.Email) ||
            string.IsNullOrWhiteSpace(request.Contraseña))
        {
            return Results.BadRequest(new
            {
                message = "Nombre, correo y contraseña obligatorios."
            });
        }

        var name = request.Name.Trim();
        var email = request.Email.Trim();

        if (name.Length < 2 || name.Length > 150 ||
            email.Length > 256 ||
            request.Contraseña.Length > 128)
        {
            return Results.BadRequest(new
            {
                message = "Longitud de los campos no válida."
            });
        }

        if (!MailAddress.TryCreate(email, out var address) ||
            !string.Equals(address.Address, email,
                StringComparison.OrdinalIgnoreCase))
        {
            return Results.BadRequest(new
            {
                message = "Correo electrónico no válido."
            });
        }

        if (await userManager.FindByEmailAsync(email) is not null)
        {
            return Results.Conflict(new
            {
                message = "No se pudo registrar la cuenta."
            });
        }

        // La matrícula se asociará después de verificar
        // la identidad académica del usuario.
        var user = new ApplicationUser
        {
            Name = name,
            UserName = email,
            Email = email,
            Matricula = null,
            CreatedByUserId = createdBy,
            CreatedAt = DateTime.UtcNow,
            LockoutEnabled = true
        };

        await using var transaction =
            await db.Database.BeginTransactionAsync();

        var creation = await userManager.CreateAsync(
            user,
            request.Contraseña);

        if (!creation.Succeeded)
        {
            return Results.BadRequest(new
            {
                message = "No se pudo crear el usuario.",
                errors = creation.Errors.Select(e => e.Description)
            });
        }

        var roleResult = await userManager.AddToRoleAsync(user, role);

        if (!roleResult.Succeeded)
        {
            return Results.Problem(
                "No se pudo asignar el rol.");
        }

        db.UserAuditLogs.Add(new UserAuditLog
        {
            PerformedByUserId = createdBy,
            TargetUserId = user.Id,
            Action = "USER_CREATED",
            Description = $"Cuenta creada con rol {role}.",
            CreatedAt = DateTime.UtcNow
        });

        await db.SaveChangesAsync();
        await transaction.CommitAsync();

        return Results.Created("/v1/users/me", new
        {
            message = "Usuario registrado correctamente.",
            user.Id,
            user.Name,
            user.Email,
            Role = role
        });
    }
}
