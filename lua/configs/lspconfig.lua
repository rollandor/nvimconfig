require("nvchad.configs.lspconfig").defaults()

-- Preserve gopls semantic tokens instead of NvChad disabling them on init.
vim.lsp.config("gopls", {
  on_init = function() end,
  settings = {
    gopls = {
      semanticTokens = true,
    },
  },
})

-- Match protoc's import root, including repositories that keep schemas in proto/.
vim.lsp.config("protols", {
  root_markers = { "buf.yaml", "buf.work.yaml", ".git" },
  cmd = function(dispatchers, config)
    local root = config.root_dir or vim.fn.getcwd()
    local include = vim.fn.isdirectory(root .. "/proto") == 1 and (root .. "/proto") or root
    return vim.lsp.rpc.start({ "protols", "--include-paths", include }, dispatchers, { cwd = root })
  end,
})

local servers = { "html", "cssls", "gopls", "protols" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
