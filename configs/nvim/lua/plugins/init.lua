return {
  { "nvim-tree/nvim-web-devicons", lazy=false },

  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    opts = {
      ensure_installed = {
        "vim",
        "lua",
        "vimdoc",
        "javascript",
        "typescript",
        "tsx",
        "python",
        "html",
        "css",
        "go",
        "rust",
        "c",
        "cpp",
        "java",
        "kotlin",
      },
      highlight = { enable = true },
      indent = { enable = true },
      install_dir = vim.fn.stdpath "data" .. "/site",
    },
  },
  {
    "nvchad/ui",
    config = function()
      require "nvchad"
    end,
  },
  {
    "nvchad/base46",
    lazy = true,
    build = function()
      require("base46").load_all_highlights()
    end,
  },
  -- 1. Mason: El "App Store" de los servidores de lenguaje
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  -- 2. Mason-lspconfig: El puente entre Mason y el LSP nativo
  {
    "williamboman/mason-lspconfig.nvim",
    opts = {
      -- Esta lista asegura que Mason los instale automáticamente
      ensure_installed = {
        "ts_ls",
        "html",
        "cssls",
        "pyright",
        "kotlin_language_server",
        "jdtls",
        "gopls",
        "rust_analyzer",
        "clangd",
      },
    },
  },
  -- 3. nvim-lspconfig: La configuración del cliente nativo
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig" -- Esto carga tu archivo de configuración
    end,
  },
  -- 4. Autocompletado (La ventanita que aparece al escribir)
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-nvim-lsp-signature-help", -- Muestra parámetros al escribir funciones
      "hrsh7th/cmp-buffer",                  -- Palabras del buffer actual
      "hrsh7th/cmp-path",                    -- Rutas del sistema de archivos
      {
        "L3MON4D3/LuaSnip",
        dependencies = {
          "rafamadriz/friendly-snippets", -- Snippets de Python, JS, etc.
        },
        config = function()
          require("luasnip.loaders.from_vscode").lazy_load() -- Carga friendly-snippets
        end,
      },
      "saadparwaiz1/cmp_luasnip", -- Fuente de LuaSnip para nvim-cmp
    },
    config = function()
      local cmp = require "cmp"
      local luasnip = require "luasnip"

      cmp.setup {
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert {
          ["<C-b>"] = cmp.mapping.scroll_docs(-4),
          ["<C-f>"] = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<CR>"] = cmp.mapping.confirm { select = true },
          -- Tab para navegar snippets y completados
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        },
        sources = cmp.config.sources(
          {
            { name = "nvim_lsp", priority = 1000 },    -- LSP (Pyright) primero
            { name = "luasnip",  priority = 750 },     -- Snippets segundo
          },
          {
            { name = "buffer",   priority = 500 },     -- Palabras del buffer
            { name = "path",     priority = 250 },     -- Rutas de archivos
          }
        ),
        -- Muestra íconos indicando el tipo de cada sugerencia
        formatting = {
          format = function(entry, vim_item)
            local source_names = {
              nvim_lsp = "[LSP]",
              luasnip  = "[Snip]",
              buffer   = "[Buf]",
              path     = "[Path]",
            }
            vim_item.menu = source_names[entry.source.name] or ""
            return vim_item
          end,
        },
      }
    end,
  },
  -- Muestra los parámetros de una función mientras escribes (firma flotante)
  {
    "hrsh7th/cmp-nvim-lsp-signature-help",
    lazy = true,
  },
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- Se carga justo antes de guardar
    opts = require "configs.conform", -- Llama al archivo que editamos arriba
  },

  --------
  -- {
  --   "kiyoon/jupynium.nvim",
  --   build = "pip3 install --user .",
  --   -- build = "uv pip install . --python=$HOME/.virtualenvs/jupynium/bin/python",
  --   -- build = "conda run --no-capture-output -n jupynium pip install .",
  -- },
  -- "rcarriga/nvim-notify",   -- optional
  -- "stevearc/dressing.nvim", -- optional, UI for :JupyniumKernelSelect
  -- {
  --   "ajbucci/ipynb.nvim",
  --   dependencies = {
  --     "nvim-treesitter/nvim-treesitter",
  --     "neovim/nvim-lspconfig",
  --     -- "nvim-tree/nvim-web-devicons", -- optional, for language icons
  --     -- "folke/snacks.nvim", -- optional, for inline images
  --   },
  --   opts = {},
  -- },
  -- {
  --   "GCBallesteros/jupytext.nvim",
  --   config = function()
  --       require("jupytext").setup({
  --           style = "markdown", -- Convierte el notebook a Markdown para editarlo mejor
  --           force_ft = "markdown",
  --       })
  --   end,
  -- },
  -- {
  --   "jmbuhr/otter.nvim",
  --   dependencies = { "neovim/nvim-lspconfig" },
  --  config = function()
  --       require("otter").setup({})
  --   end,
  -- }
}
