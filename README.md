# Sistemas Operativos AEC — avance de presentación

Prototipo académico de la capa de presentación de una plataforma interna modular. Incluye inicio, solicitudes, usuarios y reportes con **datos ficticios**. No se conecta a AEC, AWS, Odoo ni Microsoft 365.

## Ejecutar localmente
Desde la carpeta raíz:

```bash
python3 -m http.server 8080
```

Abrir `http://localhost:8080` en el navegador. No abrir `index.html` mediante `file://` si se desea reproducir el entorno web.

## Estructura
- `index.html`: documento principal y navegación.
- `assets/styles.css`: estilos, tipografía y diseño adaptable.
- `assets/app.js`: navegación modular y datos demostrativos.
- `db/schema.sql`: esquema PostgreSQL **propuesto**, no desplegado.
- `docs/modelo-datos.md`: diagrama ER en Mermaid.
- `docs/arquitectura.md`: microservicios, contratos y patrones propuestos.

## Pendiente
Aprobar AN01, perfiles y permisos, infraestructura, integración y esquema definitivo. Implementar autenticación MFA, backend TypeScript/Deno y pruebas de integración. Este repositorio documenta un avance, no una aplicación productiva.


## Referencia visual del HTML facilitado
Ver `docs/evidencia-html-aec.md`. Este repositorio es un **avance académico original** y no una copia funcional del portal empresarial. Las vistas usan datos de demostración; el fragmento HTML suministrado no incluye sus dependencias.


## Referencia visual del HTML facilitado
Ver `docs/evidencia-html-aec.md`. Este repositorio es un **avance académico original** y no una copia funcional del portal empresarial. Las vistas usan datos de demostración; el fragmento HTML suministrado no incluye sus dependencias.
