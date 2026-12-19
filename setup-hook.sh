#!/bin/sh
set -e

if [ ! -d ".git" ]; then
  echo "Error: ejecuta 'git init' antes de instalar los hooks."
  exit 1
fi

for cmd in tree python3 jq; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "Aviso: '$cmd' no está instalado. Instálalo para que los hooks funcionen correctamente."
    exit 1
  fi
done

cat << 'EOF' > .git/hooks/pre-commit
#!/bin/sh
set -e

TREE=$(tree -I '.git' --dirsfirst)
python3 -c "
import re
with open('README.md', 'r', encoding='utf-8') as f:
    content = f.read()
new_block = '<!-- TREE_START -->
\`\`\`text
' + '''$TREE''' + '
\`\`\`
<!-- TREE_END -->'
content = re.sub(r'<!-- TREE_START -->.*?<!-- TREE_END -->', new_block, content, flags=re.DOTALL)
with open('README.md', 'w', encoding='utf-8') as f:
    f.write(content)
"
git add README.md
EOF

cat << 'EOF' > .git/hooks/pre-push
#!/bin/sh
set -e

echo "Ejecutando comprobaciones previas al push..."

if grep -qE "TU_ENLACE_|TU_CORREO" index.html; then
  echo "Error: index.html todavía contiene enlaces provisionales (TU_ENLACE_* o TU_CORREO)."
  exit 1
fi

for img in resources/tu-foto.jpg resources/fondo.jpg; do
  if [ ! -f "$img" ]; then
    echo "Error: falta la imagen $img."
    exit 1
  fi
done

ls versions/*.css | xargs -n 1 basename | jq -R -s -c 'split("
")[:-1]' > versions/versions.json
if ! git diff --quiet versions/versions.json; then
  echo "Aviso: versions/versions.json estaba desactualizado. Haz 'git add versions/versions.json && git commit' antes de subir."
  exit 1
fi

echo "Todo correcto. Subiendo cambios..."
EOF

chmod +x .git/hooks/pre-commit .git/hooks/pre-push
echo "Hooks pre-commit y pre-push instalados correctamente en .git/hooks/"
