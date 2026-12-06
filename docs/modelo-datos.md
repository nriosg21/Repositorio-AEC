# Modelo entidad-relación propuesto

```mermaid
erDiagram
  APP_USUARIOS ||--o{ APP_USUARIO_ROL : tiene
  APP_ROLES ||--o{ APP_USUARIO_ROL : asigna
  APP_USUARIOS ||--o{ APP_SOLICITUDES : registra
  APP_USUARIOS |o--o{ APP_AUDITORIA : genera
  APP_USUARIOS { uuid id PK; varchar correo UK; varchar nombre; boolean activo }
  APP_ROLES { bigint id PK; varchar nombre UK }
  APP_USUARIO_ROL { uuid usuario_id FK; bigint rol_id FK }
  APP_SOLICITUDES { uuid id PK; uuid solicitante_id FK; varchar asunto; text descripcion; varchar estado; varchar referencia_odoo }
  APP_AUDITORIA { bigint id PK; uuid actor_id FK; varchar accion; varchar recurso; varchar resultado }
```

**Alcance:** modelo preliminar académico, no validado con AEC. La referencia de Odoo es un identificador externo, no una relación entre bases.
