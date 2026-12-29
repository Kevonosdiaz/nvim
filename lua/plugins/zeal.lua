return {
  "paradoxical-dev/zeal.nvim",
  event = "VeryLazy",
  keys = {
    {
      "<leader>fd",
      function()
        require("zeal").search()
      end,
      desc = "Search Zeal docs",
    },
    {
      "<leader>K",
      function()
        local query = vim.fn.expand("<cword>")
        require("zeal").search_ft(query)
      end,
      desc = "Search Zeal docs by ft for current word",
    },
  },
  opts = {
    -- config here
    picker = {
      type = "snacks",
      snacks = {
        layout = "select",
      },
    },
    ft_map = {
      lua = { "Lua_5.5" },
      cpp = { "C++", "Qt_6", "CMake" },
      py = { "Python_3" },
      go = { "Go" },
    },
  },
}
