
import sqlite3
import hashlib
import hmac
import secrets
import re
import uuid

from pathlib import Path
from contextlib import closing


RUTA_DB = Path(__file__).resolve().parent / "tutor.db"

ITERACIONES = 600_000


# ==========================================
# CONEXION A LA BASE DE DATOS
# ==========================================

def conectar():
    conexion = sqlite3.connect(RUTA_DB)
    conexion.row_factory = sqlite3.Row
    conexion.execute("PRAGMA foreign_keys = ON")
    return conexion


# ==========================================
# SEGURIDAD DE CONTRASENAS
# ==========================================

def generar_hash(password):
    salt = secrets.token_bytes(16)

    resultado = hashlib.pbkdf2_hmac(
        "sha256",
        password.encode("utf-8"),
        salt,
        ITERACIONES
    )

    return (
        f"pbkdf2_sha256${ITERACIONES}$"
        f"{salt.hex()}${resultado.hex()}"
    )


def verificar_password(password, hash_guardado):
    try:
        algoritmo, iteraciones, salt, esperado = (
            hash_guardado.split("$")
        )

        if algoritmo != "pbkdf2_sha256":
            return False

        resultado = hashlib.pbkdf2_hmac(
            "sha256",
            password.encode("utf-8"),
            bytes.fromhex(salt),
            int(iteraciones)
        )

        return hmac.compare_digest(
            resultado.hex(),
            esperado
        )

    except (ValueError, TypeError):
        return False


# ==========================================
# INICIALIZAR AUTENTICACION
# ==========================================

def inicializar_auth():
    with closing(conectar()) as conexion:
        with conexion:
            conexion.execute("""
                CREATE TABLE IF NOT EXISTS usuarios (
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    user_id TEXT UNIQUE NOT NULL,
                    nombre TEXT NOT NULL,
                    correo TEXT NOT NULL UNIQUE COLLATE NOCASE,
                    password_hash TEXT NOT NULL,
                    rol TEXT NOT NULL DEFAULT 'estudiante',
                    activo INTEGER NOT NULL DEFAULT 1,

                    CHECK (
                        rol IN (
                            'estudiante',
                            'tutor',
                            'administrador'
                        )
                    ),

                    CHECK (activo IN (0, 1)),

                    FOREIGN KEY (user_id)
                        REFERENCES alumnos(user_id)
                )
            """)


# ==========================================
# REGISTRO DE USUARIOS
# ==========================================

def registrar_usuario(nombre, correo, password):
    nombre = nombre.strip()
    correo = correo.strip().lower()

    if not 2 <= len(nombre) <= 100:
        raise ValueError("Ingresa un nombre valido.")

    if len(correo) > 254 or not re.fullmatch(
        r"[^@\s]+@[^@\s]+\.[^@\s]+",
        correo
    ):
        raise ValueError("El correo no es valido.")

    if not 8 <= len(password) <= 128:
        raise ValueError(
            "La contraseña debe tener entre 8 y 128 caracteres."
        )

    user_id = str(uuid.uuid4())
    password_hash = generar_hash(password)

    with closing(conectar()) as conexion:
        try:
            with conexion:
                existente = conexion.execute("""
                    SELECT id
                    FROM usuarios
                    WHERE correo = ?
                """, (correo,)).fetchone()

                if existente:
                    raise ValueError(
                        "El correo ya esta registrado."
                    )

                conexion.execute("""
                    INSERT INTO alumnos (
                        user_id,
                        carrera
                    )
                    VALUES (?, ?)
                """, (
                    user_id,
                    "SIN INFORMACION"
                ))

                conexion.execute("""
                    INSERT INTO usuarios (
                        user_id,
                        nombre,
                        correo,
                        password_hash,
                        rol,
                        activo
                    )
                    VALUES (?, ?, ?, ?, ?, ?)
                """, (
                    user_id,
                    nombre,
                    correo,
                    password_hash,
                    "estudiante",
                    1
                ))

        except sqlite3.IntegrityError as error:
            raise ValueError(
                "No fue posible registrar la cuenta."
            ) from error

    return {
        "mensaje": "Usuario registrado correctamente.",
        "user_id": user_id,
        "nombre": nombre,
        "correo": correo,
        "rol": "estudiante",
        "tiene_historial": False
    }


# ==========================================
# INICIO DE SESION
# ==========================================

def autenticar(correo, password):
    correo = correo.strip().lower()

    if len(correo) > 254 or not 8 <= len(password) <= 128:
        return None

    with closing(conectar()) as conexion:
        usuario = conexion.execute("""
            SELECT
                id,
                user_id,
                nombre,
                correo,
                password_hash,
                rol
            FROM usuarios
            WHERE correo = ?
            AND activo = 1
        """, (correo,)).fetchone()

        if usuario is None:
            return None

        if not verificar_password(
            password,
            usuario["password_hash"]
        ):
            return None

        historial = conexion.execute("""
            SELECT EXISTS (
                SELECT 1
                FROM materias
                WHERE user_id = ?
                AND nota_final IS NOT NULL
            )
        """, (usuario["user_id"],)).fetchone()[0]

        return {
            "id": usuario["id"],
            "user_id": usuario["user_id"],
            "nombre": usuario["nombre"],
            "correo": usuario["correo"],
            "rol": usuario["rol"],
            "tiene_historial": bool(historial)
        }


# ==========================================
# CREAR USUARIO DE DEMOSTRACION
# ==========================================

def crear_usuario_demo():
    correo = "demo@ati.example"
    password = "DemoATI2026"

    with closing(conectar()) as conexion:
        with conexion:
            existente = conexion.execute("""
                SELECT id
                FROM usuarios
                WHERE correo = ? OR user_id = ?
            """, (correo, "2")).fetchone()

            if existente:
                return "La cuenta demo ya existe."

            alumno = conexion.execute("""
                SELECT user_id
                FROM alumnos
                WHERE user_id = ?
            """, ("2",)).fetchone()

            if alumno is None:
                raise ValueError(
                    "No existe el estudiante demo con ID 2."
                )

            conexion.execute("""
                INSERT INTO usuarios (
                    user_id,
                    nombre,
                    correo,
                    password_hash,
                    rol,
                    activo
                )
                VALUES (?, ?, ?, ?, ?, ?)
            """, (
                "2",
                "Estudiante Demo",
                correo,
                generar_hash(password),
                "estudiante",
                1
            ))

    return "Cuenta demo creada correctamente."


# ==========================================
# EJECUCION PRINCIPAL
# ==========================================

if __name__ == "__main__":
    inicializar_auth()

    print("Modulo de autenticacion inicializado.")
    print(crear_usuario_demo())
