# AEC One — Prototipo empresarial de presentación

Prototipo académico de **Sistemas Operativos AEC** con interfaz empresarial responsiva, construido con HTML5, CSS3 y JavaScript ES Modules. Su objetivo es demostrar una capa de presentación funcional y documentar la arquitectura de evolución propuesta.

## Funcionalidades verificables

- Dashboard con indicadores derivados de los registros de demostración.
- Navegación entre **Vista general**, **Solicitudes**, **Usuarios y roles**, **Analítica y reportes** y **Arquitectura**.
- Creación de solicitudes con formulario validado y almacenamiento en `localStorage`.
- Búsqueda y filtrado por estado.
- Exportación CSV de solicitudes.
- Diseño adaptable a escritorio y móvil.
- Esquema SQL y documentación de microservicios propuestos en `db/` y `docs/`.

## Cómo ejecutarlo

Desde la carpeta que contiene `index.html`:

```bash
python3 -m http.server 8080
```

Abrir http://localhost:8080. No necesita instalar dependencias ni levantar una API.

## Alcance y límites

**Implementado:** interfaz, navegación, filtros, formulario, exportación CSV y almacenamiento local.

**Simulado:** usuarios, responsables, datos iniciales y tendencia histórica del gráfico principal.

**Propuesto, no implementado:** autenticación, autorización RBAC/MFA, API Gateway, microservicios, PostgreSQL e integraciones con terceros. El archivo `db/schema.sql` es un diseño inicial y no se ejecuta automáticamente.

**Persistencia:** las solicitudes nuevas se guardan solo en el navegador del dispositivo. Para restablecer la demo, borrar la clave `aec_one_requests_v1` del almacenamiento local.

## Diseño

- Identidad visual: azul corporativo, azul noche, blanco y superficies gris claro.
- Tipografía: **Manrope** para encabezados y **DM Sans** para texto, con fuentes del sistema como alternativa si Google Fonts no está disponible.
- Componentes: navegación lateral, barra superior, tarjetas KPI, tablas, gráficos SVG, modal y avisos.
- HTML semántico, controles con etiquetas y diseño responsivo.

## Organización

- `index.html`: estructura de aplicación.
- `assets/styles.css`: sistema visual y responsive.
- `assets/app.js`: navegación y lógica de demostración.
- `db/schema.sql`: esquema relacional preliminar.
- `docs/`: arquitectura y modelo de datos propuestos.

## Demostración sugerida

1. Abrir **Vista general** y explicar los KPI.
2. Entrar a **Solicitudes**, buscar un registro y filtrar por estado.
3. Crear una solicitud con el botón **Nueva solicitud**.
4. Mostrar que aparece en el listado y en los indicadores del inicio.
5. Abrir **Analítica y reportes** y exportar CSV.
6. Finalizar en **Arquitectura**, aclarando que las APIs y la base de datos son el siguiente paso.

> Este repositorio es un avance de interfaz y no representa un sistema productivo desplegado.
