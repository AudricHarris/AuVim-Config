return {
  'nvimdev/dashboard-nvim',
  event = 'VimEnter',
  dependencies = { { 'nvim-tree/nvim-web-devicons' } },
  config = function()
    -- Updated ASCII Art Logo ("AU VIM")
    local logo = {
      " █████╗ ██╗   ██╗    ██╗   ██╗██╗███╗   ███╗",
      "██╔══██╗██║   ██║    ██║   ██║██║████╗ ████║",
      "███████║██║   ██║    ██║   ██║██║██╔████╔██║",
      "██╔══██║██║   ██║    ╚██╗ ██╔╝██║██║╚██╔╝██║",
      "██║  ██║╚██████╔╝     ╚████╔╝ ██║██║ ╚═╝ ██║",
      "╚═╝  ╚═╝ ╚═════╝       ╚═══╝  ╚═╝╚═╝     ╚═╝",
      "",
    }

    -- Calculate top padding dynamically for responsive vertical centering
    local function get_centered_header()
      local total_content_height = #logo + 5 + 6
      local win_height = vim.api.nvim_win_get_height(0)
      local top_padding = math.max(0, math.floor((win_height - total_content_height) / 2))

      local header = {}
      for _ = 1, top_padding do
        table.insert(header, "")
      end
      for _, line in ipairs(logo) do
        table.insert(header, line)
      end
      return header
    end

    require('dashboard').setup({
      theme = 'doom',
      config = {
        header = get_centered_header(),

        center = {
          { icon = '🕒 ', desc = 'Recent Files               ', key = 'o', action = 'Telescope oldfiles' },
          { icon = '🔍 ', desc = 'Find Files                  ', key = 'f', action = 'Telescope find_files' },
          { icon = '⚙️  ', desc = 'Dotfiles                   ', key = 'd', action = 'Telescope find_files cwd=~/.config/nvim' },
          { icon = '📦 ', desc = 'Plugin Manager              ', key = 'l', action = 'Lazy' },
          { icon = '❌ ', desc = 'Quit Neovim                 ', key = 'q', action = 'qa' },
        },

        footer = { "", "⚡ Nvim makes programming fun." },
      },
    })
  end,
}
