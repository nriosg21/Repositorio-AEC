# Decisiones de arquitectura propuestas

**ADR-01 — Microservicios lógicos.** Separar identidad, solicitudes, reportes e integraciones en servicios TypeScript/Deno. Las fronteras son propuestas, no servicios desplegados. Acceso por gateway/BFF, contratos JSON versionados y validación del token en cada servicio.

**ADR-02 — Patrones.** API Gateway/BFF para un único punto de entrada; Repository para aislar PostgreSQL; Adapter para Odoo/Microsoft 365; DTO para contratos de entrada/salida; separación Controller–Service–Repository dentro de cada servicio.

**ADR-03 — Datos.** PostgreSQL administrado en AWS, esquema inicial en `db/schema.sql`; la propiedad de datos por servicio deberá definirse antes de producción. No permitir acceso directo desde navegador.

**ADR-04 — Seguridad.** MFA y RBAC son requisitos previstos, aún no implementados. Secretos en entorno seguro, TLS, autorización en backend y registro de auditoría.

**ADR-05 — Presentación.** SPA HTML/CSS/JS sin framework principal, módulos ES y diseño adaptable. Tipografía y paleta provisionales hasta aprobación.
