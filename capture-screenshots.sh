#!/bin/bash
# Script para capturar screenshots de la configuración
# Ejecutar después de configurar todo para documentar

echo "📸 Capturando screenshots de la configuración..."

SCREENSHOTS_DIR="screenshots"
mkdir -p "$SCREENSHOTS_DIR"

# Capturar terminal
echo "Capturando terminal..."
screencapture -x -T 0 "$SCREENSHOTS_DIR/terminal-iterm.png" 2>/dev/null || \
  echo "⚠️  No se pudo capturar. Abre iTerm2 y usa Cmd+Shift+4 manualmente"

# Capturar neovim
echo "Capturando Neovim..."
screencapture -x -T 0 "$SCREENSHOTS_DIR/neovim-dashboard.png" 2>/dev/null || \
  echo "⚠️  No se pudo capturar. Abre nvim y usa Cmd+Shift+4 manualmente"

echo ""
echo "✅ Screenshots guardados en: $SCREENSHOTS_DIR/"
echo ""
echo "Pasos para capturar manualmente:"
echo "1. Abre iTerm2 con tu configuración"
echo "2. Usa Cmd+Shift+4 para capturar una región"
echo "3. Guarda como: screenshots/terminal-iterm.png"
echo "4. Ejecuta 'nvim' y abre el dashboard"
echo "5. Captura como: screenshots/neovim-dashboard.png"
echo "6. Abre un archivo de código en Neovim"
echo "7. Captura como: screenshots/neovim-code.png"
echo ""
