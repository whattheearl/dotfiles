-- colors
vim.cmd("colorscheme default")
vim.cmd("syntax off")

local groups = {
  "Normal", "Identifier", "Keyword", "String", "Function",
  "Comment", "Statement", "PreProc", "Type", "Constant", "Special"
}

for _, group in ipairs(groups) do
  vim.api.nvim_set_hl(0, group, { fg = "#ffffff", bg = group == "Normal" and "NONE" or nil })
end

-- global setting
vim.g.have_nerd_font = false
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- settings
vim.opt.backup = false
vim.opt.breakindent = true
vim.opt.clipboard = 'unnamedplus'
vim.opt.confirm = true
vim.opt.cursorline = true
vim.opt.expandtab = true
vim.opt.ignorecase = true
vim.opt.inccommand = 'split'
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.opt.mouse = 'a'
vim.opt.scrolloff = 10
vim.opt.shiftwidth = 4
vim.opt.showmode = false
vim.opt.signcolumn = 'yes'
vim.opt.smartcase = true
vim.opt.softtabstop = 4
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.swapfile = false
vim.opt.tabstop = 4
vim.opt.timeoutlen = 300
vim.opt.undofile = true
vim.opt.updatetime = 250
vim.opt.writebackup = false

-- keymap
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-S-h>', '<C-w>H', { desc = 'Move window to the left' })
vim.keymap.set('n', '<C-S-j>', '<C-w>J', { desc = 'Move window to the lower' })
vim.keymap.set('n', '<C-S-k>', '<C-w>K', { desc = 'Move window to the upper' })
vim.keymap.set('n', '<C-S-l>', '<C-w>L', { desc = 'Move window to the right' })
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })
vim.keymap.set('n', '<leader>sg', ':FzfLua live_grep<CR>', { desc = 'Search grep.' })
vim.keymap.set('n', '<leader>sb', ':FzfLua buffers<CR>', { desc = 'Search files.' })
vim.keymap.set('n', '<leader>sf', ':FzfLua files<CR>', { desc = 'Search files.' })
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLspConfig', {}),
  callback = function(event)
    local opts = { buffer = event.buf, noremap = true, silent = true }
    vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, vim.tbl_extend('force', opts, { desc = 'Code action' }))
    vim.keymap.set('n', '<leader>f', vim.lsp.buf.format, vim.tbl_extend('force', opts, { desc = 'Format buffer' }))
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, vim.tbl_extend('force', opts, { desc = 'Go to definition' }))
    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation,
      vim.tbl_extend('force', opts, { desc = 'Go to implementation' }))
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, vim.tbl_extend('force', opts, { desc = 'Go to references' }))
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, vim.tbl_extend('force', opts, { desc = 'Hover docs' }))
  end
})

-- autocommands
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function() vim.hl.on_yank() end,
})

-- diagnostics
vim.diagnostic.config {
  update_in_insert = false,
  severity_sort = true,
  float = { border = 'rounded', source = 'if_many' },
  underline = { severity = { min = vim.diagnostic.severity.WARN } },
  virtual_text = true,   -- Text shows up at the end of the line
  virtual_lines = false, -- Text shows up underneath the line, with virtual lines
  jump = { on_jump = true },
}

vim.pack.add({ "https://github.com/mason-org/mason.nvim" })
require("mason").setup()

vim.pack.add({ "https://github.com/ibhagwan/fzf-lua" })
require('fzf-lua').setup({
  grep = {
    rg_opts =
    "--column --line-number --no-heading --color=always --smart-case --glob '!package-lock.json' --glob '!*.age' --glob '!bun.lock'"
  },
  files = {
    cwd_prompt = false,
    file_icons = false,
    winopts = {
      preview = {
        hidden = "hidden",
      },
    },
  },
})

vim.pack.add({ 'https://github.com/stevearc/oil.nvim' })
require("oil").setup()

-- vim.lsp.config['lua_ls'] = {
--   cmd = { 'lua-language-server' },
--   filetypes = { 'lua' },
--   root_markers = { { '.luarc.json', '.luarc.jsonc' }, '.git' },
--   settings = {
--     Lua = {
--       -- completion = { callSnippet = 'Replace' },
--       diagnostics = {
--         missing_parameters = false,
--       },
--       hint = {
--         enable = true,
--         arrayIndex = 'Disable',
--       },
--       runtime = {
--         version = 'LuaJIT',
--       },
--       workspace = {
--         checkThirdParty = false,
--         library = {
--           vim.env.VIMRUNTIME,
--           '${3rd}/luv/library',
--         },
--       },
--     }
--   }
-- }
-- vim.lsp.enable('lua_ls')
--
-- vim.lsp.config['html'] = {
--   cmd = { 'vscode-html-language-server', '--stdio' },
--   filetypes = { 'html' },
--   embeddedLanguages = { css = true, javascript = true },
-- }
-- vim.lsp.enable('html')
--
-- vim.lsp.config['cssls'] = {
--   cmd = { 'vscode-css-language-server', '--stdio' },
--   filetypes = { 'css', 'scss', 'less' },
--   settings = {
--     css = { validate = true },
--     scss = { validate = true },
--     less = { validate = true },
--   },
-- }
-- vim.lsp.enable('cssls')
--
vim.lsp.config['ts_ls'] = {
  cmd = { 'typescript-language-server', '--stdio' },
  filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
  root_dir = function(bufnr, on_dir)
    local root_markers = { { 'tsconfig.json', 'jsconfig.json', 'package.json' }, '.git' }
    -- Fallback to the current working directory if no project root is found.
    local project_root = vim.fs.root(bufnr, root_markers) or vim.fn.getcwd()
    on_dir(project_root)
  end,
}
vim.lsp.enable('ts_ls')

vim.lsp.config['gopls'] = {
  cmd = { 'gopls' },
  filetypes = { "go", "gomod", "gowork", "gotmpl" },
  root_dir = function(bufnr, on_dir)
    local root_markers = { 'go.mod', '.git' }
    -- Fallback to the current working directory if no project root is found.
    local project_root = vim.fs.root(bufnr, root_markers) or vim.fn.getcwd()
    on_dir(project_root)
  end,
}
vim.lsp.enable('gopls')
--
-- vim.lsp.config['svelte'] = {
--   cmd = { 'svelteserver', '--stdio' },
--   filetypes = { 'svelte' },
--   root_dir = function(bufnr, on_dir)
--     local root_markers = { { 'package.json' }, '.git' }
--     local project_root = vim.fs.root(bufnr, root_markers) or vim.fn.getcwd()
--     on_dir(project_root)
--   end,
-- }
-- vim.lsp.enable('svelte')

-- vim: ts=2 sts=2 sw=2 et
