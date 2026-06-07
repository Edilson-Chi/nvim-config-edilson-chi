return {
  "folke/which-key.nvim",
  opts = {},
  config = function()
    local wk = require("which-key")

    wk.add({
      { "<leader>f", group = "Find" },
      { "<leader>s", group = "Search" },
      { "<leader>g", group = "Git" },
      { "<leader>h", group = "Hunks" },
      { "<leader>x", group = "Diagnostics" },
    })
  end,
}
