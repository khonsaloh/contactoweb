# Gon — Web Personal Modular

Sitio web estático minimalista tipo *Linktree* con selector dinámico de diseños (`v1` a `v4`), sin cookies de rastreo ni dependencias externas.

## Estructura del proyecto

<!-- TREE_START -->
```text
.
├── resources
│   ├── email.svg
│   ├── fondo.jpg
│   ├── github.svg
│   ├── spotify.svg
│   ├── telegram.svg
│   └── tu-foto.jpg
├── versions
│   ├── v1.css
│   ├── v2.css
│   ├── v3.css
│   ├── v4.css
│   └── versions.json
├── index.html
├── Makefile
├── netlify.toml
├── README.md
├── setup-hook.sh
└── switch.js
```
<!-- TREE_END -->

## Comandos rápidos (`Makefile`)

* **`make serve`** — Arranca el servidor local en `http://localhost:8000` para probar la web y el cambio de versiones.
* **`make hooks`** — Instala los ganchos locales de Git (`pre-commit` y `pre-push`) ejecutando `./setup-hook.sh`.
* **`make tree`** — Regenera manualmente `versions/versions.json` detectando los `.css` de `versions/`.
* **`make check`** — Verifica que no queden enlaces provisionales (`TU_ENLACE_*` o `TU_CORREO`) en `index.html`.

## Qué debes personalizar antes de publicar

1. **Sustituye tu foto de perfil:** Reemplaza `resources/tu-foto.jpg` por tu retrato real (se recomienda optimizarla por debajo de 400 KB).
2. **Edita tus enlaces en `index.html`:** Cambia los marcadores `TU_ENLACE_TELEGRAM`, `TU_ENLACE_SPOTIFY` y `TU_CORREO` por tus direcciones reales.
3. **Activa los hooks (opcional tras `git init`):** Ejecuta `make hooks` para automatizar el árbol del `README.md` en cada `commit` y validar archivos antes de cada `push`.
