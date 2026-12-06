# Arquitectura propuesta

```mermaid
flowchart TD
  U[Usuario interno] --> SPA[SPA HTML5 CSS3 JS / Netlify]
  SPA --> API[API Gateway / enrutamiento]
  API --> AUTH[Servicio identidad y autorización]
  API --> SOL[Servicio solicitudes]
  API --> REP[Servicio reportes]
  SOL --> PG[(PostgreSQL AWS)]
  AUTH --> PG
  REP --> PG
  SOL --> ODOO[Adaptador Odoo - futuro]
  REP --> M365[Adaptador Microsoft 365 - futuro]
```

Los servicios TypeScript/Deno se proponen como funciones sin estado, desplegables por separado. El frontend de este repositorio es una demostración **sin backend conectado**. Se propone un gateway para autenticar, limitar solicitudes y enrutar a servicios. No se afirma que AWS, Netlify, Odoo o Microsoft 365 estén configurados.

## Patrones de diseño
- **API Gateway:** punto de entrada único, validación y enrutamiento; propuesto.
- **Repository:** abstraer SQL de reglas de negocio por servicio; propuesto.
- **Adapter:** encapsular contratos externos de Odoo y Microsoft 365; propuesto.
- **DTO:** validar datos de entrada y salida en las APIs; propuesto.

## Contratos preliminares
`GET /api/v1/solicitudes` → `200 {"items": [{"id":"uuid","asunto":"string","estado":"pendiente"}]}`.
`POST /api/v1/solicitudes` → `201 {"id":"uuid","estado":"pendiente"}` con entrada `{"asunto":"string","descripcion":"string"}`.
Errores: `400` validación, `401` no autenticado, `403` no autorizado, `500` error interno. Los contratos están sujetos a AN01 y no están implementados.

## Tipado y tipografía
HTML semántico (`header`, `nav`, `main`, `section`, `table`, `form`); `lang=es`, `meta charset=utf-8`, viewport responsivo. CSS con familia Inter y alternativa `system-ui, sans-serif`, tamaño base 16 px, títulos 30 px, encabezados de tarjeta 18 px y texto secundario 14 px. Variables y funciones JS en camelCase, módulos ES; en API TypeScript usar `string`, `boolean`, `number`, `UUID` representado como string validado, `Date` serializado ISO 8601; evitar `any`, validar entradas en servidor.

## Seguridad
MFA y RBAC son requisitos previstos, no implementados en la demo. Validar JWT del proveedor aprobado, permisos por operación, consultas parametrizadas, secretos en servidor y TLS. No publicar datos internos ni credenciales en GitHub.
