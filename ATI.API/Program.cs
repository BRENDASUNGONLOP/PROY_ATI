using ATI.API.Data;
using ATI.API.Data.Scaffolded;
using ATI.API.Models;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using ATI.API.Models.Confidente;
using ATI.API.Services;
using Microsoft.OpenApi;
using ATI.API.Auth;
using ATI.API.Llm;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.IdentityModel.Tokens;
using System.Text;
var builder = WebApplication.CreateBuilder(args);
// Registrar servicios

builder.Services.AddScoped<JwtService>();
builder.Services.AddScoped<ILlmService, LlmService>();
// PostgreSQL y Entity Framework Core
builder.Services.AddDbContext<ApplicationDbContext>(options =>
    options.UseNpgsql(
        builder.Configuration.GetConnectionString("DefaultConnection")
    )
);// Contexto de las 12 tablas académicas existentes
builder.Services.AddDbContext<AtiDatabaseContext>(options =>
    options.UseNpgsql(
        builder.Configuration.GetConnectionString("DefaultConnection")
    )
);

// ASP.NET Identity
builder.Services
    .AddIdentityCore<ApplicationUser>(options =>
    {
        options.User.RequireUniqueEmail = true;

        options.Password.RequiredLength = 8;
        options.Password.RequireDigit = true;
        options.Password.RequireUppercase = true;
        options.Password.RequireLowercase = true;
        options.Password.RequireNonAlphanumeric = true;

        options.Lockout.MaxFailedAccessAttempts = 5;
        options.Lockout.DefaultLockoutTimeSpan =
            TimeSpan.FromMinutes(15);
    })
    .AddRoles<IdentityRole>()
    .AddEntityFrameworkStores<ApplicationDbContext>()
    .AddSignInManager()
    .AddDefaultTokenProviders();
// Cliente HTTP para comunicarse con Confidente Digital (Python)
builder.Services.AddHttpClient("ConfidenteDigital", client =>
{
    var baseUrl = builder.Configuration[
        "Microservices:ConfidenteDigital:BaseUrl"
    ];

    if (string.IsNullOrWhiteSpace(baseUrl))
    {
        throw new InvalidOperationException(
            "No se configuró la dirección de Confidente Digital."
        );
    }

    client.BaseAddress = new Uri(baseUrl);
    client.Timeout = TimeSpan.FromSeconds(180);
});

builder.Services.AddHttpClient<RecomendacionesService>(
    client =>
    {
        client.BaseAddress = new Uri(
            builder.Configuration[
                "Microservices:ConfidenteDigital:BaseUrl"]!
        );

        client.Timeout = TimeSpan.FromSeconds(330);
    });

builder.Services.AddScoped<ConfidenteDigitalService>();
// Configurar autenticación JWT
var jwtKey = builder.Configuration["Jwt:Key"]
    ?? throw new InvalidOperationException(
        "No se encontró la clave JWT.");

var jwtIssuer = builder.Configuration["Jwt:Issuer"];
var jwtAudience = builder.Configuration["Jwt:Audience"];
if (string.IsNullOrWhiteSpace(jwtIssuer) ||
    string.IsNullOrWhiteSpace(jwtAudience))
{
    throw new InvalidOperationException(
        "La configuración JWT está incompleta.");
}
builder.Services.AddAuthentication(options =>
{
    options.DefaultAuthenticateScheme =
        JwtBearerDefaults.AuthenticationScheme;

    options.DefaultChallengeScheme =
        JwtBearerDefaults.AuthenticationScheme;
})
.AddJwtBearer(options =>
{
    options.TokenValidationParameters = new TokenValidationParameters
    {
        ValidateIssuer = true,
        ValidIssuer = jwtIssuer,

        ValidateAudience = true,
        ValidAudience = jwtAudience,

        ValidateLifetime = true,
        ClockSkew = TimeSpan.Zero,

        ValidateIssuerSigningKey = true,
        IssuerSigningKey = new SymmetricSecurityKey(
            Encoding.UTF8.GetBytes(jwtKey)),
        RoleClaimType = System.Security.Claims.ClaimTypes.Role
    };
});

builder.Services.AddAuthorization();
// Registrar servicios
builder.Services.AddOpenApi();
builder.Services.AddSwaggerGen(options =>
{
    options.SwaggerDoc("v1", new OpenApiInfo
    {
        Title = "ATI.API",
        Version = "v1"
    });

    options.AddSecurityDefinition("Bearer", new OpenApiSecurityScheme
    {
        Name = "Authorization",
        Type = SecuritySchemeType.Http,
        Scheme = "bearer",
        BearerFormat = "JWT",
        In = ParameterLocation.Header,
        Description = "Autenticación mediante token JWT."
    });

    options.AddSecurityRequirement(document =>
        new OpenApiSecurityRequirement
        {
            [new OpenApiSecuritySchemeReference("Bearer", document)] = []
        });
});

builder.Services.AddCors(options =>
{
    options.AddPolicy("FlutterLocal", policy =>
    {
        policy.WithOrigins(
                "http://localhost:5173",
                "http://127.0.0.1:5173"
            )
            .AllowAnyHeader()
            .AllowAnyMethod();
    });
});

var app = builder.Build();

// Inicializar roles de ATI
using (var scope = app.Services.CreateScope())
{
    var roleManager = scope.ServiceProvider
        .GetRequiredService<RoleManager<IdentityRole>>();

    string[] roles =
    {
        AppRoles.Administrador,
        AppRoles.Estudiante,
        AppRoles.Tutor,

    };

    foreach (var role in roles)
    {
        if (!await roleManager.RoleExistsAsync(role))
        {
            var resultado = await roleManager.CreateAsync(
                new IdentityRole(role)
            );

            if (!resultado.Succeeded)
            {
                var errores = string.Join(
                    "; ",
                    resultado.Errors.Select(e => e.Description)
                );

                throw new InvalidOperationException(
                    $"No se pudo crear el rol {role}: {errores}"
                );
            }
        }
    }
}

app.MapLlmEndpoints();
app.MapAuthEndpoints();

// API de recomendaciones de Confidente Digital

app.MapGet(
    "/api/recomendaciones/{user_id}",
    async (
        string user_id,
        RecomendacionesService servicio) =>
    {
        try
        {
            var resultado =
                await servicio.ObtenerRecomendacionesAsync(user_id);

            return resultado is null
                ? Results.NotFound(new
                {
                    mensaje = "No se encontraron recomendaciones."
                })
                : Results.Ok(resultado);
        }
        catch (HttpRequestException)
        {
            return Results.Problem(
                title: "No fue posible obtener las recomendaciones.",
                statusCode: 503
            );
        }
        catch (TaskCanceledException)
        {
            return Results.Problem(
                title: "Tiempo de espera agotado al obtener recomendaciones.",
                statusCode: 504
            );
        }
    })
    .RequireAuthorization(policy =>
    policy.RequireRole(AppRoles.Tutor, AppRoles.Administrador))
    .WithTags("Recomendaciones")
    .WithName("ObtenerRecomendaciones");

app.MapGet(
    "/api/recomendaciones-ia/{user_id}",
    async (
        string user_id,
        RecomendacionesService servicio) =>
    {
        try
        {
            var resultado =
                await servicio.ObtenerRecomendacionesIAAsync(user_id);

            return resultado is null
                ? Results.NotFound(new
                {
                    mensaje = "No se encontraron recomendaciones IA."
                })
                : Results.Ok(resultado);
        }
        catch (HttpRequestException)
        {
            return Results.Problem(
                title: "No fue posible obtener las recomendaciones IA.",
                statusCode: 503
            );
        }
        catch (TaskCanceledException)
        {
            return Results.Problem(
                title: "Tiempo de espera agotado al obtener recomendaciones IA.",
                statusCode: 504
            );
        }
    })
    .RequireAuthorization(policy =>
    policy.RequireRole(AppRoles.Administrador))
    .WithTags("Recomendaciones")
    .WithName("ObtenerRecomendacionesIA");

app.MapPost(
    "/api/confidente-digital/preguntar",
    async (
        PreguntaRag solicitud,
        ConfidenteDigitalService servicio) =>
    {
        if (string.IsNullOrWhiteSpace(solicitud.Pregunta))
        {
            return Results.BadRequest(new
            {
                mensaje = "La pregunta es obligatoria."
            });
        }

        try
        {
            var respuesta = await servicio.PreguntarAsync(
                solicitud
            );

            return Results.Ok(respuesta);
        }
        catch (TimeoutException)
        {
            return Results.Problem(
                title: "Tiempo de espera agotado al comunicarse con Confidente Digital",
                statusCode: 504
            );
        }
        catch (HttpRequestException ex)
    when (ex.StatusCode.HasValue)
        {
            var codigo = (int)ex.StatusCode.Value;

            return Results.Problem(
                title: codigo == 500
                    ? "Error interno en Confidente Digital"
                    : "Confidente Digital respondió con un error",
                statusCode: codigo
            );
        }
        catch (HttpRequestException)
        {
            return Results.Problem(
                title: "No fue posible comunicarse con Confidente Digital",
                statusCode: 503
            );
        }
    })
    .RequireAuthorization()
    .WithTags("Integración")
    .WithName("PreguntarConfidenteDigital");

if (app.Environment.IsDevelopment())
{
    app.MapGet(
        "/api/confidente-digital/salud",
        async (ConfidenteDigitalService servicio) =>
        {
            try
            {
                var respuesta = await servicio.ObtenerSaludAsync();

                return Results.Ok(new
                {
                    status = "Conectado",
                    microservicio = "ConfidenteDigital",
                    respuesta
                });
            }
            catch (TimeoutException)
            {
                return Results.Problem(
                    title: "Tiempo de espera agotado al consultar Python",
                    statusCode: 504
                );
            }
            catch (HttpRequestException ex)
                when (ex.StatusCode.HasValue)
            {
                var codigo = (int)ex.StatusCode.Value;

                return Results.Problem(
                    title: "Confidente Digital respondió con un error",
                    statusCode: codigo
                );
            }
            catch (HttpRequestException)
            {
                return Results.Problem(
                    title: "No se pudo conectar con Confidente Digital",
                    statusCode: 503
                );
            }
        })
        .WithTags("Integración")
        .WithName("ConfidenteDigitalHealth");
}

// Configurar OpenAPI
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();

    app.UseSwaggerUI(options =>
    {
        options.SwaggerEndpoint(
            "/swagger/v1/swagger.json",
            "ATI.API v1"
        );
    });
}

// Configurar HTTPS
app.UseHttpsRedirection();
app.UseCors("FlutterLocal");
app.UseAuthentication();
app.UseAuthorization();

// Endpoint de comprobación
app.MapGet("/api/health", () =>
{
    return Results.Ok(new
    {
        status = "Activo",
        application = "ATI.API",
        message = "La API funciona correctamente"
    });
})
.WithName("HealthCheck")
.WithTags("Sistema");
// Comprobar conexión del contexto académico
if (app.Environment.IsDevelopment())
{
    app.MapGet("/api/database/academica/health",
        async (AtiDatabaseContext db) =>
        {
            try
            {
                bool conectado = await db.Database.CanConnectAsync();

                return conectado
                    ? Results.Ok(new
                    {
                        status = "Conectado",
                        database = "ATI",
                        contexto = "AtiDatabaseContext",
                        tablas = 12
                    })
                    : Results.Problem(
                        title: "No se pudo conectar con la base académica",
                        statusCode: 503
                    );
            }
            catch (Exception)
            {
                return Results.Problem(
                    title: "Error al conectar con el contexto académico",
                    statusCode: 503
                );
            }
        });
}
if (app.Environment.IsDevelopment())
{
    app.MapGet("/api/database/health", async (
        ApplicationDbContext db) =>
    {
        try
        {
            bool conectado = await db.Database.CanConnectAsync();

            return conectado
                ? Results.Ok(new
                {
                    status = "Conectado",
                    database = "ATI",
                    provider = "PostgreSQL"
                })
                : Results.Problem(
                    title: "No se pudo conectar con PostgreSQL",
                    statusCode: 503
                );
        }
        catch (Exception)
        {
            return Results.Problem(
                title: "Error al conectar con PostgreSQL",
                statusCode: 503
            );
        }
    });
}

// Iniciar aplicación
await ATI.API.Auth.AdminBootstrap.InicializarAsync(app);

app.Run();
