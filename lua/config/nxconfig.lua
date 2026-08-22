vim.filetype.add({
  extension = {
    nx = "nexus",
    op = "nexus",
  },
})

local function setup_nexus_lsp()
  local lsp_path = vim.fn.expand("~/Projects/Github/Nexus-Programming-Language/LSP/server.js")

  vim.api.nvim_create_autocmd("FileType", {
    pattern = "nexus",
    callback = function(args)
      vim.lsp.start({
        name = "nexus_lsp",
        cmd = { "node", lsp_path, "--stdio" },
        root_dir = vim.fs.root(args.buf, { ".git", "package.json", "nexus.config" }) 
                   or vim.fs.dirname(args.file),
        settings = {},
      })
    end,
  })
end

setup_nexus_lsp()

local function semantic_colors()
  vim.api.nvim_set_hl(0, "@lsp.type.keyword",    { fg = "#E06C75", bold = true })

  vim.api.nvim_set_hl(0, "@lsp.type.type",       { fg = "#4A9CFF" })
  vim.api.nvim_set_hl(0, "@lsp.type.class",      { fg = "#4A9CFF" })

  vim.api.nvim_set_hl(0, "@lsp.type.function",   { fg = "#A599E9", bold = false })
  vim.api.nvim_set_hl(0, "@lsp.type.method",     { fg = "#A599E9", italic = true })

  vim.api.nvim_set_hl(0, "@lsp.type.string",     { fg = "#7FBC6F" })

  vim.api.nvim_set_hl(0, "@lsp.type.variable",   { fg = "#ABB2BF" })
  vim.api.nvim_set_hl(0, "@lsp.type.parameter",  { fg = "#D19A66", italic = true })
  vim.api.nvim_set_hl(0, "@lsp.type.property",   { fg = "#C678DD" })
  vim.api.nvim_set_hl(0, "@lsp.type.enumMember", { fg = "#61AFEF" })
  vim.api.nvim_set_hl(0, "@lsp.type.number",     { fg = "#D19A66" })

  vim.api.nvim_set_hl(0, "@lsp.type.comment",    { fg = "#6E7A9C", italic = true })
  vim.api.nvim_set_hl(0, "@lsp.type.operator",   { fg = "#fd83d7" })
end

semantic_colors()
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = semantic_colors,
})

vim.highlight.priorities.semantic_tokens = 95
