return {
  'folke/tokyonight.nvim',
  lazy = false,
  priority = 1000,
  opts = {
    style = 'storm',
    on_highlights = function(hl, c)
      hl.DashboardHeader = {
        fg = '#FFD700',
        bold = true,
      }
    end,
  },
  config = function(_, opts)
    require('tokyonight').setup(opts)
    vim.cmd([[colorscheme tokyonight]])
  end,
}
