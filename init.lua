-- Workaround for deprecated calls in older plugins for now
vim.deprecate = function() end

-- Includes vim settings and keybindings
require("core")

-- [Lazy, Plugins, and Stuff]
require("config.lazy")
-- vim.cmd([[colorscheme luna]])
-- vim.cmd([[colorscheme doom-one]])
vim.cmd([[colorscheme catppuccin-mocha]])

-- Floating terminal mini plugin
require("float-term")

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "cpp", "h", "hpp" },
  callback = function()
    vim.treesitter.start()
    -- vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
    -- vim.wo[0][0].foldmethod = "expr"
  end,
})

-- Enable plugins
require("mini.ai").setup()
require("mini.surround").setup()
require("mini.bracketed").setup()

vim.g.lazygit_floating_window_scaling_factor = 1.0 -- scaling factor for floating window
