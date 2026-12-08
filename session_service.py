
import hashlib
import secrets
import time

from contextlib import closing
from auth_service import conectar


DURACION_SESION = 8 * 60 * 60


def inicializar_sesiones():
    with closing(conectar()) as conexion:
        with conexion:
            conexion.execute("""
                CREATE TABLE IF NOT EXISTS sesiones (
                    token_hash TEXT PRIMARY KEY,
                    usuario_id INTEGER NOT NULL,
                    creada_en INTEGER NOT NULL,
                    expira_en INTEGER NOT NULL,

                    FOREIGN KEY (usuario_id)
                        REFERENCES usuarios(id)
                        ON DELETE CASCADE
                )
            """)


def hash_token(token):
    return hashlib.sha256(
        token.encode("utf-8")
    ).hexdigest()


def crear_sesion(usuario_id):
    token = secrets.token_urlsafe(32)
    ahora = int(time.time())
    expiracion = ahora + DURACION_SESION

    with closing(conectar()) as conexion:
        with conexion:
            conexion.execute("""
                DELETE FROM sesiones
                WHERE expira_en <= ?
            """, (ahora,))

            conexion.execute("""
                INSERT INTO sesiones (
                    token_hash,
                    usuario_id,
                    creada_en,
                    expira_en
                )
                VALUES (?, ?, ?, ?)
            """, (
                hash_token(token),
                usuario_id,
                ahora,
                expiracion
            ))

    return {
        "access_token": token,
        "token_type": "bearer",
        "expires_in": DURACION_SESION
    }


def obtener_usuario_sesion(token):
    if not token or len(token) > 256:
        return None

    ahora = int(time.time())

    with closing(conectar()) as conexion:
        usuario = conexion.execute("""
            SELECT
                u.id,
                u.user_id,
                u.nombre,
                u.correo,
                u.rol
            FROM sesiones s
            INNER JOIN usuarios u
                ON s.usuario_id = u.id
            WHERE s.token_hash = ?
                AND s.expira_en > ?
                AND u.activo = 1
        """, (
            hash_token(token),
            ahora
        )).fetchone()

        if usuario is None:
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


def cerrar_sesion(token):
    with closing(conectar()) as conexion:
        with conexion:
            conexion.execute("""
                DELETE FROM sesiones
                WHERE token_hash = ?
            """, (hash_token(token),))


if __name__ == "__main__":
    inicializar_sesiones()
    print("Modulo de sesiones inicializado.")
