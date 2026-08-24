vim.api.nvim_create_user_command('Space', function()
  vim.bo.expandtab = true
  vim.cmd('retab!')
  print('Indentation set to Spaces (' .. vim.bo.shiftwidth .. ')')
end, { desc = 'Convert indentation to spaces and set expandtab' })

-- Convert current indentation and settings to Tabs
vim.api.nvim_create_user_command('Tab', function()
  vim.bo.expandtab = false
  vim.cmd('retab!')
  print('Indentation set to Tabs (' .. vim.bo.tabstop .. ')')
end, { desc = 'Convert indentation to tabs and disable expandtab' })
