namespace ATI.API.Auth;

// Datos que recibimos cuando un usuario inicia sesión.
public record LoginRequest(
    string Email,
    string Contraseña
);

// Datos que devolveremos después del inicio de sesión.
public record LoginResponse(
    string AccessToken,
    string TokenType,
    DateTime ExpiresAt
);
