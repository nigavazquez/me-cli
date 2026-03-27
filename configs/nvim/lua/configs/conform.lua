local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    -- Web (Next.js, React, JS, TS, HTML, CSS)
    javascript = { "prettier" },
    typescript = { "prettier" },
    javascriptreact = { "prettier" },
    typescriptreact = { "prettier" },
    json = { "prettier" },
    html = { "prettier" },
    css = { "prettier" },
    -- Backend y otros
    python = { "black" },
    go = { "gofmt" },
    rust = { "rustfmt" },
    c = { "clang-format" },
    cpp = { "clang-format" },
    java = { "google-java-format" },
  },

  format_on_save = {
    -- Estos settings hacen que el guardado sea fluido
    timeout_ms = 500,
    lsp_fallback = true,
  },
}

return options
