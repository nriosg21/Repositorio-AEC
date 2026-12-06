-- Esquema propuesto; no ejecutar sobre bases de producción sin aprobación.
CREATE TABLE app_roles (id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY, nombre VARCHAR(60) NOT NULL UNIQUE);
CREATE TABLE app_usuarios (id UUID PRIMARY KEY, correo VARCHAR(254) NOT NULL UNIQUE, nombre VARCHAR(120) NOT NULL, activo BOOLEAN NOT NULL DEFAULT TRUE, creado_en TIMESTAMPTZ NOT NULL DEFAULT NOW());
CREATE TABLE app_usuario_rol (usuario_id UUID NOT NULL REFERENCES app_usuarios(id), rol_id BIGINT NOT NULL REFERENCES app_roles(id), PRIMARY KEY(usuario_id,rol_id));
CREATE TABLE app_solicitudes (id UUID PRIMARY KEY, solicitante_id UUID NOT NULL REFERENCES app_usuarios(id), asunto VARCHAR(160) NOT NULL, descripcion TEXT NOT NULL, estado VARCHAR(24) NOT NULL DEFAULT 'pendiente' CHECK(estado IN ('pendiente','revision','finalizada','cancelada')), referencia_odoo VARCHAR(100), creado_en TIMESTAMPTZ NOT NULL DEFAULT NOW(), actualizado_en TIMESTAMPTZ NOT NULL DEFAULT NOW());
CREATE INDEX idx_solicitudes_solicitante ON app_solicitudes(solicitante_id);
CREATE TABLE app_auditoria (id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY, actor_id UUID REFERENCES app_usuarios(id), accion VARCHAR(80) NOT NULL, recurso VARCHAR(100) NOT NULL, resultado VARCHAR(30) NOT NULL, creado_en TIMESTAMPTZ NOT NULL DEFAULT NOW());
