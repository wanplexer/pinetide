#!/bin/bash
# Makes assets/styles.css again. Run it after using a new Tailwind class in index.html.
set -euo pipefail
cd "$(dirname "$0")/.."
echo '@tailwind base;@tailwind components;@tailwind utilities;' | npx --yes tailwindcss@3.4.17 -i - -o assets/styles.css --content index.html --minify
