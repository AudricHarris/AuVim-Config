return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    triggers = {
      { "<leader>", mode = { "n", "v", "x" } },
    },
    filter = function(mapping)
      return mapping.desc and mapping.desc ~= ""
    end,
  },
  config = function(_, opts)
    local wk = require("which-key")
    wk.setup(opts)

    wk.add({
      { "<leader>f", group = "Find / Telescope" },
      { "<leader>l", group = "LSP / Diagnostics" },
      { "<leader>h", group = "Harpoon Menu" },
      { "<leader>d", group = "Debugger" },
    })
  end,
}
