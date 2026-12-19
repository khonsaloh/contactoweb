.PHONY: serve hooks tree check

# Levanta un servidor local en http://localhost:8000
serve:
	python3 -m http.server 8000

# Instala los hooks locales de Git (pre-commit y pre-push)
hooks:
	./setup-hook.sh

# Regenera manualmente versions/versions.json con los CSS actuales
tree:
	ls versions/*.css | xargs -n 1 basename | jq -R -s -c 'split("\n")[:-1]' > versions/versions.json
	@echo "versions/versions.json actualizado."

# Comprueba que no queden marcadores provisionales antes de publicar
check:
	@if grep -qE "TU_ENLACE_|TU_CORREO" index.html; then \
		echo "Error: index.html todavía contiene enlaces provisionales."; \
		exit 1; \
	else \
		echo "OK: index.html listo para publicar."; \
	fi
