
from fastapi import APIRouter, Depends, HTTPException
from fastapi.security import HTTPBearer, HTTPAuthorizationCredentials
from pydantic import BaseModel, Field

from auth_service import registrar_usuario, autenticar

from session_service import (
    crear_sesion,
    obtener_usuario_sesion,
    cerrar_sesion
)


router = APIRouter(
    prefix="/auth",
    tags=["Autenticacion"]
)

seguridad = HTTPBearer(auto_error=False)


# ==========================================
# MODELOS DE DATOS
# ==========================================

class RegistroRequest(BaseModel):
    nombre: str = Field(min_length=2, max_length=100)
    correo: str = Field(min_length=5, max_length=254)
    password: str = Field(min_length=8, max_length=128)


class LoginRequest(BaseModel):
    correo: str = Field(min_length=5, max_length=254)
    password: str = Field(min_length=1, max_length=128)


# ==========================================
# VALIDAR TOKEN
# ==========================================

def obtener_token(
    credenciales: HTTPAuthorizationCredentials = Depends(seguridad)
):
    if credenciales is None:
        raise HTTPException(
            status_code=401,
            detail="Debes iniciar sesion.",
            headers={"WWW-Authenticate": "Bearer"}
        )

    return credenciales.credentials


def usuario_actual(token: str = Depends(obtener_token)):
    usuario = obtener_usuario_sesion(token)

    if usuario is None:
        raise HTTPException(
            status_code=401,
            detail="Sesion invalida o expirada.",
            headers={"WWW-Authenticate": "Bearer"}
        )

    return usuario


# ==========================================
# REGISTRAR USUARIO
# ==========================================

@router.post("/register", status_code=201)
def registro(datos: RegistroRequest):
    try:
        return registrar_usuario(
            datos.nombre,
            datos.correo,
            datos.password
        )

    except ValueError as error:
        raise HTTPException(
            status_code=400,
            detail=str(error)
        ) from error


# ==========================================
# INICIAR SESION
# ==========================================

@router.post("/login")
def login(datos: LoginRequest):
    usuario = autenticar(
        datos.correo,
        datos.password
    )

    if usuario is None:
        raise HTTPException(
            status_code=401,
            detail="Correo o contraseña incorrectos."
        )

    sesion = crear_sesion(usuario["id"])

    return {
        **sesion,
        "usuario": usuario
    }


# ==========================================
# CONSULTAR USUARIO AUTENTICADO
# ==========================================

@router.get("/me")
def consultar_usuario(
    usuario: dict = Depends(usuario_actual)
):
    return usuario


# ==========================================
# CERRAR SESION
# ==========================================

@router.post("/logout")
def logout(token: str = Depends(obtener_token)):
    cerrar_sesion(token)

    return {
        "mensaje": "Sesion cerrada correctamente."
    }
