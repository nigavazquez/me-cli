#!/bin/bash
set -e

echo "🚀 Instalando configuración de terminal..."

# Colores
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Función para imprimir
print_step() {
    echo -e "${BLUE}[PASO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[✓]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[!]${NC} $1"
}

# Verificar que estamos en macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "Este script está diseñado para macOS."
    exit 1
fi

# 1. Instalar Homebrew si no existe
print_step "Verificando Homebrew..."
if ! command -v brew &> /dev/null; then
    echo "/bin/bash -c \"$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
print_success "Homebrew instalado"

# 2. Actualizar Homebrew
print_step "Actualizando Homebrew..."
brew update
print_success "Homebrew actualizado"

# 3. Instalar herramientas básicas
print_step "Instalando herramientas básicas..."
brew install git curl wget neovim stylua fnm
print_success "Herramientas básicas instaladas"

# 4. Instalar iTerm2
print_step "Instalando iTerm2..."
if ! brew list --cask iterm2 &> /dev/null; then
    brew install --cask iterm2
fi
print_success "iTerm2 instalado"

# 5. Instalar Nerd Fonts
print_step "Instalando Nerd Fonts..."
brew install --cask font-jetbrains-mono-nerd-font
print_success "Nerd Fonts instalado"

# 6. Actualizar caché de fuentes
print_step "Actualizando caché de fuentes..."
fc-cache -fv
print_success "Caché de fuentes actualizado"

# 7. Instalar Oh My Zsh
print_step "Verificando Oh My Zsh..."
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi
print_success "Oh My Zsh instalado"

# 8. Instalar zsh-autosuggestions
print_step "Instalando zsh-autosuggestions..."
ZSH_CUSTOM=${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions \
        $ZSH_CUSTOM/plugins/zsh-autosuggestions
fi
print_success "zsh-autosuggestions instalado"

# 9. Instalar Powerlevel10k
print_step "Instalando Powerlevel10k..."
if [ ! -d "$ZSH_CUSTOM/themes/powerlevel10k" ]; then
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
        $ZSH_CUSTOM/themes/powerlevel10k
fi
print_success "Powerlevel10k instalado"

# 10. Copiar configuración de zsh
print_step "Copiando configuración de zsh..."
cp configs/zsh/.zshrc ~
cp configs/zsh/.p10k.zsh ~
print_success "Configuración de zsh copiada"

# 11. Configurar NvChad
print_step "Configurando Neovim con NvChad..."
if [ -d "$HOME/.config/nvim" ]; then
    print_warning "Backupeando configuración anterior de nvim..."
    mv ~/.config/nvim ~/.config/nvim.backup.$(date +%Y%m%d%H%M%S)
fi

# Crear estructura de directorios
mkdir -p ~/.config/nvim/lua/configs
mkdir -p ~/.config/nvim/lua/plugins

# Clonar NvChad base
git clone https://github.com/NvChad/NvChad ~/.config/nvim --depth 1

# Copiar configuraciones personalizadas
cp configs/nvim/init.lua ~/.config/nvim/init.lua
cp -r configs/nvim/lua/* ~/.config/nvim/lua/
cp configs/nvim/lazy-lock.json ~/.config/nvim/lazy-lock.json
cp configs/nvim/.stylua.toml ~/.config/nvim/.stylua.toml

print_success "NvChad configurado"

# 12. Instalar formateadores y LSPs
print_step "Instalando formateadores..."
pip install black pynvim --quiet
npm install -g prettier --quiet 2>/dev/null || true
print_success "Formateadores instalados"

# 13. Configurar Git
print_step "Configurando Git..."
git config --global core.editor "nvim"
git config --global pull.rebase true
print_success "Git configurado"

# 14. Instalar fnm y Node.js
print_step "Instalando Node.js con fnm..."
if command -v fnm &> /dev/null; then
    fnm install --lts
    fnm use --lts
fi
print_success "Node.js instalado"

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  ✅ Instalación completada!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "Pasos siguientes:"
echo "  1. Ejecuta: source ~/.zshrc"
echo "  2. Abre iTerm2 y configura la fuente: JetBrains Mono Nerd Font"
echo "  3. Ejecuta: nvim +Lazy sync"
echo "  4. Reinicia nvim para cargar todos los plugins"
echo ""
echo "Para personalizar Powerlevel10k: p10k configure"
echo ""
