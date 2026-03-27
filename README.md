# 🚀 Configuración Completa de Terminal para macOS

Mi entorno de desarrollo optimizado con iTerm2, Oh My Zsh, Neovim (NvChad) y herramientas modernas.

## 📸 Vista Previa

### Terminal (iTerm2 + Oh My Zsh + Powerlevel10k)

```
┌─────────────────────────────────────────────────────────────────────────────┐
│   nicov@MacBook-Pro  ~  10:34:25                                           │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ❯ cd ~/projects                                                            │
│                                                                             │
│    projects   ⬡ master   ✓                                                 │
│                                                                             │
│  ❯ nvim .                                                                   │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

**Características:**
- ✅ Tema oscuro **One Dark**
- ✅ Iconos **Nerd Fonts** (íconos de carpetas, git, etc.)
- ✅ Segmentos personalizados (git, nvm, directorio)
- ✅ Autocompletado inteligente con **zsh-autosuggestions**
- ✅ Colores syntax highlighting para comandos

### Neovim + NvChad Dashboard

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                                                                             │
│   ███▄    █  ███        ███          │                                      │
│   ██ ▀█   █   ██        ██           │                                      │
│   ██  ▀█  █    ██      ██            │                                      │
│   ██   ▀█ █     ██    ██             │                                      │
│   ██    ▀██      ██  ██              │                                      │
│   ██     ▀█       ████               │                                      │
│   ██      ▀        ▀▀                │                                      │
│                                     │                                      │
│      Powered By NicoV               │                                      │
│                                     │                                      │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│     󰀂  Find File                    󱥚  Themes                             │
│     󰈭  Recent Files                 󰭫  Find Word                            │
│     󱃰  Lazy Update                  󰌍  Checkhealth                         │
│                                                                             │
├─────────────────────────────────────────────────────────────────────────────┤
│  �  Loaded 40/40 plugins in 125ms                                           │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Neovim - Editor de Código

```
┌─────────────────────────────────────────────────────────────────────────────┐
│  󰿕 nvim - Neovim                              ✕ │~/.config/nvim/init.lua│
├─────────────────────────────────────────────────────────────────────────────┤
│  L  lua  configs  plugins                                                                      │
│  ├─  1  vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"                    │
│  ├─  2  vim.g.mapleader = " "                                                          │
│  ├─  3                                                                                │
│  ├─  4  print(vim.fn.stdpath)                                                          │
│  ├─  5                                                                                │
│  ├─  6  -- bootstrap lazy and all plugins                                             │
│  ├─  7  local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"                  │
│  ├─  8                                                                                │
│  ├─  9  if not vim.uv.fs_stat(lazypath) then                                         │
│  ├─ 10    local repo = "https://github.com/folke/lazy.nvim.git"                     │
│  ├─ 11    vim.fn.system { "git", "clone", "--filter=blob:none", repo, ...}          │
│  ├─ 12  end                                                                           │
│  ├─ 13                                                                                │
│  ├─ 14  vim.opt.rtp:prepend(lazypath)                                               │
│  ├─ 15                                                                                │
│  ├─ 16  local lazy_config = require "configs.lazy"                                    │
│  ├─ 17                                                                                │
│  ├─ 18  require("lazy").setup({                                                      │
│  ├─ 19    {                                                                           │
│  ├─ 20      "NvChad/NvChad",                                                         │
│  ├─ 21      lazy = false,                                                            │
│  ├─ 22      branch = "v2.5",                                                         │
│  ├─ 23      import = "nvchad.plugins",                                               │
│  ├─ 24    },                                                                           │
│  ├─ 25                                                                                │
│  ├─ 26    { import = "plugins" },                                                    │
│  ├─ 27  }, lazy_config)                                                              │
│  ├─ 28                                                                                │
│  ├─ 29  -- load theme                                                               │
│  ├─ 30  dofile(vim.g.base46_cache .. "defaults")                                    │
│  ├─ 31  dofile(vim.g.base46_cache .. "statusline")                                 │
│  ├─ 32                                                                                │
│  ├─ 33  -- (method 2, for non lazyloaders) to load all highlights at once           │
│  ├─ 34  for _, v in ipairs(vim.fn.readdir(vim.g.base46_cache)) do                   │
│  ├─ 35    dofile(vim.g.base46_cache .. v)                                           │
│  ├─ 36  end                                                                           │
│  ├─ 37                                                                                │
│  ├─ 38  require "options"                                                            │
│  ├─ 39  require "autocmds"                                                          │
│  ├─ 40                                                                                │
│  ├─ 41  vim.schedule(function()                                                      │
│  ├─ 42    require "mappings"                                                        │
│  ├─ 43  end)                                                                          │
│  ├─ 44                                                                                │
│  ├─ 45  -- vim.lsp.enable('pyright')                                               │
│  ├─ 46                                                                                │
│  │                     init.lua                                        46 L  3 WC  │
│  ├─────────────────────────────────────────────────────────────────────────────┤
│  │  N  │  ┃  │  10,1    │  6%  │  Latin1  │  utf-8  │  Lua  │  VCS  │   │      │
│  └─────────────────────────────────────────────────────────────────────────────┘
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## 📋 Tabla de Contenidos

1. [Herramientas Instaladas](#-herramientas-instaladas)
2. [Estructura del Proyecto](#-estructura-del-proyecto)
3. [Instalación Paso a Paso](#-instalación-paso-a-paso)
4. [Configuración de iTerm2](#-configuración-de-iterm2)
5. [Configuración de Oh My Zsh](#-configuración-de-oh-my-zsh)
6. [Configuración de Neovim con NvChad](#-configuración-de-neovim-con-nvchad)
7. [Atajos de Teclado](#-atajos-de-teclado)
8. [LSPs y Formateadores](#-lsps-y-formateadores)
9. [Solución de Problemas](#-olución-de-problemas)
10. [Script de Instalación](#-script-de-instalación)

---

## 🛠️ Herramientas Instaladas

### Software Principal

| Herramienta | Versión | Descripción |
|------------|---------|-------------|
| **macOS** | Sonoma+ | Sistema operativo |
| **iTerm2** | 3.6.9+ | Emulador de terminal mejorado |
| **zsh** | 5.9 | Shell moderno |
| **Oh My Zsh** | latest | Framework de configuración Zsh |
| **Neovim** | latest | Editor de texto extensible |
| **NvChad** | v2.5 | Framework de configuración Neovim |
| **Homebrew** | latest | Gestor de paquetes |

### Gestores de Versiones

| Herramienta | Versión | Descripción |
|------------|---------|-------------|
| **NVM** | latest | Gestor de versiones Node.js |
| **FNM** | 1.38.1 | Gestor de versiones Node.js (rápido) |

### Plugins de Oh My Zsh

| Plugin | Descripción |
|--------|-------------|
| **git** | Comandos shortcut para git |
| **zsh-autosuggestions** | Autocompletado basado en historial |

### Temas

| Componente | Nombre | Descripción |
|------------|--------|-------------|
| **Zsh Theme** | Powerlevel10k | Prompt optimizado con iconos |
| **Neovim Theme** | onedark | Tema oscuro consistente |
| **iTerm2 Theme** | One Dark | Colores del terminal |

---

## 📁 Estructura del Proyecto

```
mi-config/
├── README.md                      # Este archivo
├── install.sh                     # Script de instalación automática
├── screenshots/                  # Capturas de pantalla
│   └── (capturas de la config)
└── configs/
    ├── zsh/
    │   ├── .zshrc               # Configuración principal de Zsh
    │   └── .p10k.zsh            # Configuración de Powerlevel10k
    ├── iterm2/
    │   └── com.googlecode.iterm2.plist  # Perfil de iTerm2
    └── nvim/
        ├── init.lua             # Punto de entrada de Neovim
        ├── chadrc.lua           # Configuración de NvChad
        ├── options.lua          # Opciones de Neovim
        ├── autocmds.lua         # Comandos automáticos
        ├── mappings.lua         # Atajos de teclado
        ├── lazy-lock.json      # Lock file de plugins
        ├── .stylua.toml        # Config de formateador Lua
        └── lua/
            ├── configs/
            │   ├── lazy.lua      # Configuración de lazy.nvim
            │   ├── lspconfig.lua # Configuración de LSPs
            │   └── conform.lua   # Configuración de formateadores
            └── plugins/
                └── init.lua     # Definición de plugins
```

---

## 📦 Instalación Paso a Paso

### Paso 1: Instalar Homebrew

**¿Qué es?** Homebrew es el gestor de paquetes para macOS.

```bash
# Ejecutar en terminal:
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Después de instalar, agregar al PATH (Apple Silicon):
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"

# Verificar instalación:
brew --version
```

**Resultado esperado:**
```
Homebrew 4.x.x
Homebrew/homebrew-core (git revision xxx)
```

---

### Paso 2: Instalar Herramientas Básicas

```bash
# Herramientas de desarrollo
brew install git curl wget neovim stylua fnm

# Verificar:
git --version  # git version 2.x.x
nvim --version # NVIM v0.x.x
```

---

### Paso 3: Instalar iTerm2

```bash
# Opción 1: Con Homebrew (recomendado)
brew install --cask iterm2

# Opción 2: Descargar manualmente
# https://iterm2.com/downloads.html

# Después de instalar, abrir iTerm2
open -a iTerm2
```

---

### Paso 4: Configurar iTerm2

#### 4.1 Importar Perfil One Dark

```bash
# Ubicación del perfil:
configs/iterm2/com.googlecode.iterm2.plist

# Pasos para importar:
# 1. Abre iTerm2
# 2. Ve a: iTerm2 → Preferences → Profiles → General
# 3. Marca "Load preferences from a custom folder or URL"
# 4. Selecciona: configs/iterm2/
# 5. Marca "Save changes to folder when iTerm2 quits"
# 6. Cierra y abre iTerm2
```

#### 4.2 Configurar Fuente

```bash
# Instalar Nerd Fonts
brew install --cask font-jetbrains-mono-nerd-font

# Actualizar caché de fuentes
fc-cache -fv
```

**En iTerm2:**
1. Ve a: Preferences → Profiles → Text → Font
2. Selecciona: **JetBrainsMono Nerd Font** (tamaño 14pt)
3. Marca: **Use ligatures**

#### 4.3 Configuración Adicional

```
Preferences → Appearance:
├── Theme: Minimal
├── Tabs: Show tab bar in full screen
└── Dimming: Reduce window opacity when inactive

Preferences → Profiles → Window:
├── Transparency: 10-15%
├── Blur: Enable
└── Style: Maximum

Preferences → Profiles → Terminal:
└── Scrollback Buffer: 10000 lines
```

---

### Paso 5: Instalar Oh My Zsh

```bash
# Instalar Oh My Zsh
sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Verificar instalación:
ls -la ~/.oh-my-zsh
```

**Resultado esperado:**
```
drwxr-xr-x  staff  704 ... .oh-my-zsh/
├── lib/
├── plugins/
├── templates/
├── tools/
└── oh-my-zsh.sh
```

---

### Paso 6: Instalar Powerlevel10k

**¿Qué es?** Un tema optimizado para zsh con iconos y mejor rendimiento.

```bash
# Clonar el tema
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
  ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/themes/powerlevel10k

# Instalar fuente Powerline (para iconos)
# (Ya instalada en paso anterior)
```

**Configurar el tema (opcional):**
```bash
# Ejecutar el asistente de configuración
p10k configure

# O simplemente copiar mi configuración ya optimizada:
cp configs/zsh/.p10k.zsh ~/
```

---

### Paso 7: Instalar zsh-autosuggestions

**¿Qué es?** Plugin que sugiere comandos basados en tu historial.

```bash
# Clonar el plugin
git clone https://github.com/zsh-users/zsh-autosuggestions \
  ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions

# Verificar:
ls -la ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions/
```

---

### Paso 8: Configurar .zshrc

```bash
# Backup del archivo actual (si existe)
[ -f ~/.zshrc ] && cp ~/.zshrc ~/.zshrc.backup

# Copiar nueva configuración
cp configs/zsh/.zshrc ~/

# Recargar configuración
source ~/.zshrc
```

**Mi configuración incluye:**
- ✅ Tema Powerlevel10k
- ✅ Plugins: git, zsh-autosuggestions
- ✅ Soporte NVM
- ✅ PATH optimizado
- ✅ Aliases útiles

---

### Paso 9: Instalar Neovim

```bash
# Con Homebrew
brew install neovim

# Verificar:
nvim --version

# Instalar Python provider (necesario para algunos plugins)
pip install pynvim
```

---

### Paso 10: Instalar NvChad

```bash
# Backup de configuración existente
[ -d ~/.config/nvim ] && mv ~/.config/nvim ~/.config/nvim.backup

# Clonar NvChad base
git clone https://github.com/NvChad/NvChad ~/.config/nvim --depth 1

# Importante: NO ejecutar :NvChad en Neovim
# (Eso sobrescribiría las configuraciones personalizadas)

# En su lugar, copiar nuestras configuraciones:
cp -r configs/nvim/* ~/.config/nvim/

# Verificar estructura:
ls -la ~/.config/nvim/
```

**Estructura esperada:**
```
.config/nvim/
├── init.lua
├── chadrc.lua
├── lazy-lock.json
├── .stylua.toml
└── lua/
    ├── autocmds.lua
    ├── mappings.lua
    ├── options.lua
    ├── configs/
    │   ├── conform.lua
    │   ├── lazy.lua
    │   └── lspconfig.lua
    └── plugins/
        └── init.lua
```

---

### Paso 11: Inicializar Plugins

```bash
# Abrir Neovim
nvim

# Esperar a que se instalen los plugins (automático)
# Esto puede tomar 2-5 minutos la primera vez

# Cuando termine, verificar con:
:Lazy

# Sincronizar todos los plugins:
:Lazy sync
```

---

### Paso 12: Instalar LSPs y Formateadores

```bash
# Python - Black (formateador)
pip install black

# JavaScript/TypeScript - Prettier (formateador)
npm install -g prettier

# Lua - StyLua (formateador, ya instalado con brew)
# brew install stylua

# Abrir Neovim e instalar LSPs automáticamente
nvim +LspInstallInfo

# O usar Mason (plugin ya instalado)
nvim
:Mason

# Instalar desde la interfaz:
# - pyright
# - ts_ls
# - html
# - cssls
# - gopls
# - rust_analyzer
# - clangd
```

---

### Paso 13: Configurar Git

```bash
# Configurar identidad
git config --global user.name "Tu Nombre"
git config --global user.email "tu@email.com"

# Configurar editor
git config --global core.editor "nvim"

# Configurar pull
git config --global pull.rebase true

# Verificar:
git config --list
```

---

## ⚙️ Configuración de iTerm2

### Importar Perfil Completo

```bash
# El perfil incluye:
# - Colores One Dark
# - Fuente JetBrains Mono Nerd Font
# - Transparencias
# - Configuración de teclado

# Pasos:
open configs/iterm2/com.googlecode.iterm2.plist

# Luego en iTerm2:
# Preferences → General → Preferences
# Load preferences from custom folder → configs/iterm2/
```

### Configuración Manual Detallada

#### Apariencia
```
Preferences → Appearance:
├── General:
│   ├── Theme: Minimal
│   └── Tab bar location: Top
├── Tabs:
│   ├── Show tab bar: Always
│   └── Show tab close button: When tab is active
└── Dimming:
    └── Dim inactive split panes: 30%
```

#### Text
```
Preferences → Profiles → Text:
├── Font: JetBrains Mono Nerd Font 14pt
├── Non-ASCII Font: JetBrains Mono Nerd Font 14pt
├── Use ligatures: ✓
└── Antialiasing: ✓ (Rounded)
```

#### Colors
```
Preferences → Profiles → Colors:
├── Color Presets: One Dark (importar)
├── Background: #1E1E1E
├── Foreground: #E0E0E0
├── Bold: #E0E0E0
├── Cursor: #BBE0E0
└── Selection: #44475A
```

#### Window
```
Preferences → Profiles → Window:
├── Style: Maximum
├── Transparency: 10%
├── Blur: ✓
└── Columns: 200, Rows: 50 (para mejor visualización)
```

#### Terminal
```
Preferences → Profiles → Terminal:
├── Scrollback buffer: 10000 lines
├── Unlimited scrollback: ✗
└── Bell: Sound (None)
```

---

## 🐚 Configuración de Oh My Zsh

### Archivo .zshrc Explicado

```bash
# ============================================================================
# OH MY ZSH CONFIG
# ============================================================================

# Habilitar Powerlevel10k instant prompt
# Esto mejora significativamente el tiempo de carga
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Ruta de instalación de Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"

# Tema de Oh My Zsh
ZSH_THEME="powerlevel10k/powerlevel10k"

# Plugins activos
plugins=(git zsh-autosuggestions)

# Cargar Oh My Zsh
source $ZSH/oh-my-zsh.sh

# ============================================================================
# NVM CONFIGURATION
# ============================================================================
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# ============================================================================
# PATH CONFIGURATION
# ============================================================================
export PATH="/opt/homebrew/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
```

### Powerlevel10k - Características

```
┌─────────────────────────────────────────────────────────────────────────┐
│  nicov@MacBook-Pro  ~/projects/me-cli  10:34:25  ✗                      │
├─────────────────────────────────────────────────────────────────────────┤
│                                                                         │
│  Segmentos del prompt:                                                  │
│  ├── User@Host (rojo si root)                                          │
│  ├── Directorio actual (resaltado)                                     │
│  ├── Git branch (verde si limpio)                                      │
│  ├── Estado git (✓ limpio, ✗ con cambios, ⚡ stash)                    │
│  └── Timestamp                                                          │
│                                                                         │
│  Iconos Nerd Fonts:                                                     │
│  ├──  Branch de git                                                  │
│  ├── ✓ Cambios guardados                                               │
│  ├── ✗ Conflictos                                                      │
│  ├── ⬡ Símbolo de hexagonal                                            │
│  └──  Carpeta                                                          │
│                                                                         │
└─────────────────────────────────────────────────────────────────────────┘
```

### zsh-autosuggestions - Uso

```
┌─────────────────────────────────────────────────────────────────────────┐
│  ❯ git push origin ma                                                 │
│     ↑                                                                  │
│     Escribir y suggestions aparecen en gris                            │
│     Presionar → para aceptar                                            │
│                                                                         │
│  Sugerencias basadas en:                                                │
│  ├── Historial de comandos                                             │
│  ├── Comandos recientes                                                │
│  └── Patrones de uso frecuente                                         │
│                                                                         │
└─────────────────────────────────────────────────────────────────────────┘
```

**Comandos de navegación:**
- `→` (flecha derecha): Aceptar sugerencia
- `Ctrl+F`: Aceptar sugerencia
- `↑/↓`: Navegar entre sugerencias
- `Ctrl+G`: Descartar sugerencia

---

## 📝 Configuración de Neovim con NvChad

### Dashboard de NvChad

```
┌─────────────────────────────────────────────────────────────────────────┐
│                                                                         │
│  ███▄    █  ███        ███              Bienvenido a                   │
│  ██ ▀█   █   ██        ██               Neovim + NvChad               │
│  ██  ▀█  █    ██      ██                                              │
│  ██   ▀█ █     ██    ██                Plugins instalados: 40         │
│  ██    ▀██      ██  ██                 Tiempo de carga: ~125ms        │
│  ██     ▀█       ████                                               │
│  ██      ▀        ▀▀                                                │
│                                                                         │
├─────────────────────────────────────────────────────────────────────────┤
│                                                                         │
│  ACCIONES RÁPIDAS                                                       │
│  ───────────────                                                        │
│  󰀂  Buscar archivo          <Space> ff                               │
│  󱥚  Temas disponibles        <Space> th                               │
│  󰈭  Archivos recientes       <Space> fo                               │
│  󰭫  Buscar texto             <Space> fw                               │
│  󰃀  NvimTree                 <Space> e                                │
│  󱃰  Actualizar plugins       :Lazy sync                               │
│                                                                         │
├─────────────────────────────────────────────────────────────────────────┤
│  💾 Lazy • loaded 40/40 plugins in 125ms                                │
└─────────────────────────────────────────────────────────────────────────┘
```

### Explorador de Archivos (NvimTree)

```
┌─────────────────────────────────────────────────────────────────────────┐
│  󰿕 NvimTree                                          X │  utf-8 │     │
├─────────────────────────────────────────────────────────────────────────┤
│  ..                                                                       │
│  ├── 📁 configs                                                          │
│  │   ├── 📁 iterm2                                                       │
│  │   │   └── 📄 com.googlecode.iterm2.plist                              │
│  │   ├── 📁 nvim                                                         │
│  │   │   ├── 📄 init.lua                                                  │
│  │   │   ├── 📄 chadrc.lua                                               │
│  │   │   ├── 📄 lazy-lock.json                                           │
│  │   │   └── 📁 lua                                                      │
│  │   │       ├── 📁 configs                                              │
│  │   │       └── 📁 plugins                                              │
│  │   └── 📁 zsh                                                          │
│  │       ├── 📄 .zshrc                                                   │
│  │       └── 📄 .p10k.zsh                                                │
│  ├── 📄 README.md                                                        │
│  └── 📄 install.sh                                                       │
│                                                                           │
└─────────────────────────────────────────────────────────────────────────┘
```

### Autocompletado LSP

```
┌─────────────────────────────────────────────────────────────────────────┐
│  fn my_function(param1: string, param2: number) → void                  │
│  ├─ 2 params                                                            │
│  │                                                                       │
│  ┌─ Autocompletado ──────────────────────────────────────────────────┐  │
│  │  �etro │ 1. │ pyright::documentHighlight                          │  │
│  │  �etro │ 2. │ pyright::textDocument/hover                        │  │
│  │  �etro │ 3. │ pylint::extension                                  │  │
│  │  �etro │ 4. │ python::Python (built-in)                          │  │
│  └───────────────────────────────────────────────────────────────────┘  │
│         ▲                                                                │
│         └── Selección actual con detalle del item                       │
│                                                                             │
│  Fuentes de autocompletado:                                                │
│  ├── [LSP]  Servidor de lenguaje (Pyright, TS, etc.)                     │
│  ├── [Snip] Snippets (LuaSnip)                                            │
│  ├── [Buf]  Palabras del buffer actual                                    │
│  └── [Path] Rutas de archivos                                             │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────┘
```

### Navegación deBuffers/Tabs

```
┌─────────────────────────────────────────────────────────────────────────┐
│  󰿕 nvim - Neovim                                      ✕ │ 3 buffers  │
├─────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  Buffer 1 (init.lua)          │  Buffer 2 (mappings.lua)                   │
│  ─────────────────           │  ────────────────────                       │
│  vim.g.mapleader = " "       │  local map = vim.keymap.set                │
│                              │                                           │
│                              │                                           │
│                              │                                           │
│                              │                                           │
│                              │                                           │
│                              │                                           │
├─────────────────────────────────────────────────────────────────────────┤
│  │ init.lua │ mappings.lua │ chadrc.lua │                               │
│  └──────────────────────────────────────────────────────────────────────┘
│                                                                             │
│  Atajos para buffers:                                                      │
│  ├── Alt+h: Buffer anterior                                               │
│  ├── Alt+l: Buffer siguiente                                              │
│  └── Alt+w: Cerrar buffer                                                 │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────┘
```

---

## ⌨️ Atajos de Teclado

### Neovim - Atajos Personalizados

| Atajo | Acción | Descripción |
|-------|--------|-------------|
| `jk` | `<ESC>` | Salir del modo insertar (rápido) |
| `;` | `:` | Entrar en modo comando |
| `Ctrl+h` | `<C-w>h` | Ir a ventana izquierda |
| `Ctrl+l` | `<C-w>l` | Ir a ventana derecha |
| `Ctrl+j` | `<C-w>j` | Ir a ventana inferior |
| `Ctrl+k` | `<C-w>k` | Ir a ventana superior |
| `Alt+l` | `:bnext` | Buffer siguiente |
| `Alt+h` | `:bprevious` | Buffer anterior |
| `Alt+w` | `:bd` | Cerrar buffer actual |

### NvChad - Atajos por Defecto

| Atajo | Acción |
|-------|--------|
| `Space` | Leader key |
| `,` | Menú de archivos (Telescope) |
| `:` | Comandos |
| `Ctrl+r` | Buscar comandos recientes |
| `Ctrl+n` | Toggle NvimTree |
| `Ctrl+t` | Nueva pestaña terminal |
| `Tab` | Siguiente item en autocompletado |
| `Shift+Tab` | Item anterior en autocompletado |
| `Ctrl+Space` | Forzar autocompletado |
| `Ctrl+u` | Scroll arriba |
| `Ctrl+d` | Scroll abajo |

### NvimTree

| Atajo | Acción |
|-------|--------|
| `Space+e` | Abrir/cerrar árbol |
| `o` | Abrir archivo |
| `O` | Abrir archivo en nueva ventana |
| `r` | Renombrar |
| `d` | Eliminar |
| `y` | Copiar nombre |
| `a` | Nuevo archivo |
| `x` | Cortar |
| `c` | Copiar |

### Telescope

| Atajo | Acción |
|-------|--------|
| `Space+ff` | Buscar archivos |
| `Space+fg` | Buscar texto (live grep) |
| `Space+fb` | Buscar en buffers |
| `Space+fh` | Buscar ayuda |
| `Space+fr` | Archivos recientes |
| `Ctrl+p` | Búsqueda rápida |

---

## 🔧 LSPs y Formateadores

### Servidores LSP Configurados

| Lenguaje | LSP | Formateador | Instalador |
|----------|-----|-------------|------------|
| TypeScript | ts_ls | prettier | Mason |
| JavaScript | ts_ls | prettier | Mason |
| HTML | html | prettier | Mason |
| CSS | cssls | prettier | Mason |
| Python | pyright | black | Mason |
| Go | gopls | gofmt | Mason |
| Rust | rust_analyzer | rustfmt | Mason |
| C/C++ | clangd | clang-format | Mason |
| Java | jdtls | google-java-format | Mason |
| Kotlin | kotlin_language_server | - | Mason |
| Lua | sumneko_lua | stylua | Mason |

### Instalación Manual de LSPs

```bash
# Abrir Neovim y ejecutar:
nvim

# En Neovim:
:Mason

# Interfaz visual para instalar/gestionar LSPs

# O por línea de comandos:
mason install pyright typescript-language-server
```

### Formateadores - Comandos

```bash
# Formatear archivo actual (Neovim)
:Lazy reload conform.nvim

# Formatear con atajo
<Space>cf

# Formatear selección
:'<,'>Format

# Formatear al guardar (automático con conform.nvim)
# Configurado en configs/nvim/lua/configs/conform.lua
```

### Instalar Formateadores Externos

```bash
# Python - Black
pip install black

# JavaScript/TypeScript - Prettier
npm install -g prettier

# Lua - StyLua
brew install stylua

# Go - gofmt (incluido con Go)
# brew install go

# Rust - rustfmt
rustup component add rustfmt

# C/C++ - clang-format
brew install clang-format

# Java - google-java-format
brew install google-java-format
```

---

## 🔨 Solución de Problemas

### Neovim no carga plugins

```bash
# Limpiar cache y reinstalar
rm -rf ~/.local/share/nvim
rm -rf ~/.local/state/nvim
rm -rf ~/.cache/nvim

# Abrir Neovim (se reinstalarán los plugins)
nvim
```

### LSP no funciona

```bash
# Reinstalar servidores LSP
nvim +LspInstallInfo

# O ejecutar:
:Mason

# Ver logs de LSP:
:LspLog

# Reiniciar LSP:
:LspStop
:LspStart
```

### Tema Powerlevel10k no se muestra

```bash
# Verificar que la fuente está instalada
fc-list | grep -i nerd

# Instalar fuente si no está
brew install --cask font-jetbrains-mono-nerd-font
fc-cache -fv

# Verificar que iTerm2 usa la fuente correcta
# Preferences → Profiles → Text → Font
```

### zsh-autosuggestions no funciona

```bash
# Verificar que el plugin está cargado
echo $plugins | grep autosuggestions

# Si no, agregarlo manualmente
nvim ~/.zshrc
# Agregar: plugins=(git zsh-autosuggestions)
source ~/.zshrc
```

### Errores de permisos

```bash
# Reparar permisos del directorio HOME
chmod 755 ~
chmod 755 ~/.config
chmod 755 ~/.config/nvim
chmod 755 ~/.oh-my-zsh
```

---

## 📜 Script de Instalación

### Uso del Script Automático

```bash
# Hacer ejecutable
chmod +x install.sh

# Ejecutar
./install.sh

# El script instalará:
# 1. Homebrew
# 2. Herramientas básicas (git, curl, wget, neovim, stylua, fnm)
# 3. iTerm2
# 4. Nerd Fonts
# 5. Oh My Zsh
# 6. Powerlevel10k
# 7. zsh-autosuggestions
# 8. NvChad
# 9. Formateadores (black, prettier)
```

### Pasos Post-Instalación

```bash
# 1. Recargar shell
source ~/.zshrc

# 2. Configurar iTerm2 (importar perfil)
# Preferences → Profiles → General → Load preferences from folder

# 3. Inicializar Neovim
nvim +Lazy sync

# 4. Reiniciar terminal
# Cerrar y abrir iTerm2

# 5. Personalizar Powerlevel10k (opcional)
p10k configure
```

---

## 🎨 Personalización

### Cambiar Tema de Neovim

```bash
# En Neovim:
NvChadUpdate

# O editar chadrc.lua:
nvim ~/.config/nvim/lua/chadrc.lua

# Cambiar tema:
base46 = {
    theme = "onedark", -- Cambiar a: tokyonight, dracula, gruvchad
}
```

### Agregar Plugins

```bash
# Editar archivo de plugins:
nvim ~/.config/nvim/lua/plugins/init.lua

# Agregar nuevo plugin:
{
    "autor/plugin-name",
    config = function()
        require("plugin").setup()
    end,
}

# Recargar plugins:
:Lazy sync
```

### Personalizar Colores iTerm2

```bash
# Importar perfil personalizado
# O editar manualmente:
# Preferences → Profiles → Colors → Color Presets → One Dark

# O exportar perfil actual:
# Preferences → Profiles → (seleccionar) → Other Actions → Export
```

---

## 📊 Mantenimiento

### Actualizar Oh My Zsh

```bash
omz update
```

### Actualizar Plugins de Neovim

```bash
# En Neovim:
:Lazy sync

# O actualizar individualmente:
:Lazy update
```

### Actualizar Fuentes

```bash
brew upgrade font-jetbrains-mono-nerd-font
fc-cache -fv
```

### Backup de Configuración

```bash
# Crear backup completo
tar -czvf backup-config-$(date +%Y%m%d).tar.gz \
  ~/.zshrc \
  ~/.p10k.zsh \
  ~/.config/nvim/ \
  ~/.oh-my-zsh/custom/
```

---

## 📚 Recursos

- [Oh My Zsh](https://ohmyz.sh/)
- [Powerlevel10k](https://github.com/romkatv/powerlevel10k)
- [NvChad](https://nvchad.com/)
- [lazy.nvim](https://github.com/folke/lazy.nvim)
- [iTerm2](https://iterm2.com/)
- [Nerd Fonts](https://www.nerdfonts.com/)
- [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)

---

**Autor:** NicoV  
**Última actualización:** Marzo 2026  
**Versión:** 1.0.0
