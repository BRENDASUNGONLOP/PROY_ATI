
-- Tutor Académico Inteligente UMB
-- Inicialización de PostgreSQL + pgvector

CREATE EXTENSION IF NOT EXISTS vector;

CREATE TABLE IF NOT EXISTS documentos_vectoriales (
    id BIGSERIAL PRIMARY KEY,
    documento TEXT NOT NULL,
    contenido TEXT NOT NULL,
    embedding VECTOR(768) NOT NULL,
    fecha_creacion TIMESTAMPTZ DEFAULT NOW(),
    pagina INTEGER
);

CREATE INDEX IF NOT EXISTS idx_documentos_nombre
ON documentos_vectoriales (documento);

CREATE INDEX IF NOT EXISTS idx_documentos_pagina
ON documentos_vectoriales (documento, pagina);
