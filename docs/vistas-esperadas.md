# Vistas esperadas — prototipo académico

Las pantallas actuales son demostrativas y no incluyen autenticación real ni persistencia.

| Vista | Ruta SPA | Elementos | Integración futura |
|---|---|---|---|
| Inicio | `#inicio` | indicadores, bienvenida, menú | API de solicitudes y reportes |
| Solicitudes | `#solicitudes` | tabla, formulario y estados | `GET/POST /api/v1/solicitudes` |
| Usuarios | `#usuarios` | perfiles conceptuales | `GET /api/v1/usuarios` |
| Reportes | `#reportes` | resumen, exportación CSV de demostración | `GET /api/v1/reportes/resumen` |

## Identidad visual propuesta (pendiente de validación AEC)
- Fuente: Inter, Arial, sans-serif como fallback; sin depender de fuentes externas para operar.
- Encabezados: 28–32 px, peso 700; subtítulos: 18–22 px, peso 600; cuerpo: 14–16 px, peso 400.
- Tipos HTML: `email` para correos, `text` para asunto, `textarea` para descripción, `button` para acciones.
- Accesibilidad: etiquetas asociadas, foco visible, estados `aria-current` y mensajes con `role=status`.
- JavaScript de presentación: módulos ES, valores de formularios como cadenas, validación de longitud y escape de HTML.

## Limitaciones
Los datos son ficticios. No hay control de acceso efectivo, APIs conectadas ni despliegue de producción.
