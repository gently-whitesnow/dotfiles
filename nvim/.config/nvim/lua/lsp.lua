-- Mason + LSP
require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = {
    "ts_ls",          -- TypeScript/JS
    "eslint",         -- если есть eslint
    "lua_ls",         -- конфиг nvim
    -- C# варианты: один из
    -- "omnisharp",
    -- "csharp_ls",
  },
})

local lspconfig = require("lspconfig")
local cmp = require("cmp")
local cmp_lsp = require("cmp_nvim_lsp")

cmp.setup({
  snippet = {
    expand = function(args) require("luasnip").lsp_expand(args.body) end,
  },
  mapping = cmp.mapping.preset.insert({
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
    ["<Tab>"] = cmp.mapping.select_next_item(),
    ["<S-Tab>"] = cmp.mapping.select_prev_item(),
  }),
  sources = {
    { name = "nvim_lsp" },
    { name = "luasnip" },
  }
})

local capabilities = cmp_lsp.default_capabilities()

local on_attach = function(_, bufnr)
  local map = function(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
  end

  map("n", "gd", vim.lsp.buf.definition, "Go to definition")
  map("n", "gr", vim.lsp.buf.references, "References")
  map("n", "K", vim.lsp.buf.hover, "Hover")
  map("n", "<leader>cr", vim.lsp.buf.rename, "Rename symbol")
  map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
  map("n", "<leader>cd", vim.diagnostic.open_float, "Line diagnostics")
end

-- LSP servers
lspconfig.ts_ls.setup({ on_attach = on_attach, capabilities = capabilities })
lspconfig.eslint.setup({ on_attach = on_attach, capabilities = capabilities })
lspconfig.lua_ls.setup({
  on_attach = on_attach,
  capabilities = capabilities,
  settings = {
    Lua = {
      diagnostics = { globals = { "vim" } },
    }
  }
})

-- Telescope keymaps
local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Grep" })
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Buffers" })

-- Conform formatting (ручной формат по хоткею)
local conform = require("conform")
vim.keymap.set("n", "<leader>cf", function()
  conform.format({ lsp_fallback = true })
end, { desc = "Format" })