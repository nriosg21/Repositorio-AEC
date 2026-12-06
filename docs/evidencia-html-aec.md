# Evidencia del HTML de referencia AEC

Fuente: fragmento HTML facilitado para el proyecto, no repositorio completo.

## Elementos verificados
- `lang="es"`, meta viewport, título `Sistemas Operativos AEC`, color de tema `#034693`.
- Hoja de estilos `nucleo/estilos.css` y módulo ES `nucleo/portal.js` (los archivos referenciados no fueron suministrados).
- Recursos `/vendor/tabler-icons.min.css`, `/vendor/supabase.js`, `/vendor/xlsx.full.min.js`, `/vendor/jspdf.umd.min.js`, `/vendor/jspdf.plugin.autotable.min.js`, `/vendor/pdf-lib.min.js`, `/vendor/react.production.min.js`, `/vendor/react-dom.production.min.js`, `/vendor/html2canvas.min.js` y `/vendor/chart.umd.min.js`.
- Contenedores `#loading`, `#login-view`, `#nav`, `#content`, `#sync`, `#u-name`, `#u-role` y menú lateral con botón de salida.
- Barra superior con reloj, estado de sincronización y ficha del usuario.

## Qué no demuestra el fragmento
No confirma la implementación efectiva de MFA, RBAC, microservicios, PostgreSQL, integración con Odoo/Microsoft 365, ni los tipos de letra de `nucleo/estilos.css`. Las librerías incluidas no prueban que todas se usen.

## Ajuste al prototipo académico
Se adopta como referencia de diseño un shell con pantalla de acceso, navegación lateral, topbar y carga de módulos. Las vistas de solicitudes, usuarios y reportes son maquetas propuestas, no capturas de módulos existentes de AEC. La fuente de respaldo es `Arial, sans-serif`; la fuente corporativa exacta queda por verificar al recibir `nucleo/estilos.css`.
