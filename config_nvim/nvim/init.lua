--  To finish install: Had to install TSInstall c help vim lua python rust go markdown
--   :checkhealth
--   pip install pyright
--
vim.opt.number = true
vim.opt.signcolumn = 'yes'
--vim.opt.colorscheme = 'retrobox'

--  Packer: Self setup
local ensure_packer = function()
  local fn = vim.fn
  local install_path = fn.stdpath('data')..'/site/pack/packer/start/packer.nvim'
  if fn.empty(fn.glob(install_path)) > 0 then
    fn.system({'git', 'clone', '--depth', '1', 'https://github.com/wbthomason/packer.nvim', install_path})
    vim.cmd [[packadd packer.nvim]]
    return true
  end
  return false
end
local packer_bootstrap = ensure_packer()

return require('packer').startup(function(use)
--  vim.cmd 'colorscheme retrobox'
--  TODO: periscope ctrlp
--  TODO: shiftK https://github.com/Kellel/dotfiles/tree/main
  use 'wbthomason/packer.nvim'
  use 'ray-x/go.nvim'
  use 'ray-x/guihua.lua' -- floating window support
  use 'neovim/nvim-lspconfig'
  -- use 'neoclide/coc.nvim'
  use 'nvim-treesitter/nvim-treesitter'

  use {
    'nvim-telescope/telescope.nvim',
     requires = { {'nvim-lua/plenary.nvim'} }
}
--  use 'fatih/vim-go'
--  use {
--    'nvim-treesitter/nvim-treesitter',
--    run = function()
--      local ts_update = require('nvim-treesitter.install').update({ with_sync = true })
--      ts_update()
--    end,
--  }

  -- Automatically set up your configuration after cloning packer.nvim
  -- Put this at the end after all plugins
  if packer_bootstrap then
    require('packer').sync()
  end

  require('go').setup({
  floaterm = {   -- position
    posititon = 'auto', -- one of {`top`, `bottom`, `left`, `right`, `center`, `auto`}
    width = 0.45, -- width of float window if not auto
    height = 0.98, -- height of float window if not auto
    title_colors = 'solarized', -- default to nord, one of {'nord', 'tokyo', 'dracula', 'rainbow', 'solarized ', 'monokai'}
                              -- can also set to a list of colors to define colors to choose from
                              -- e.g {'#D8DEE9', '#5E81AC', '#88C0D0', '#EBCB8B', '#A3BE8C', '#B48EAD'}
  }

  })

  -- not inline errors
  vim.lsp.handlers["textDocument/publishDiagnostics"] = vim.lsp.with(
    vim.lsp.diagnostic.on_publish_diagnostics, {
      virtual_text = false,
      underline = true,
      signs = true,
    }
  )
  vim.keymap.set("n", "<leader>en", ":lua vim.diagnostic.goto_next()<CR>")
  vim.keymap.set("n", "<leader>ep", ":lua vim.diagnostic.goto_prev()<CR>")


  require'lspconfig'.gopls.setup{}
  require'lspconfig'.pyright.setup{}

  require('telescope').setup{
    
  }

  local format_sync_grp = vim.api.nvim_create_augroup("GoFormat", {})
  vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.go",
  callback = function()
   require('go.format').goimports()
  end,
  group = format_sync_grp,
})

end)

-- https://www.reddit.com/r/neovim/comments/ng0dj0/lsp_diagnostics_query_is_there_an_way_to_toggle/
-- vim.g.diagnostics_active = true
-- function _G.toggle_diagnostics()
--   if vim.g.diagnostics_active then
--     vim.g.diagnostics_active = false
--     vim.lsp.diagnostic.clear(0)
--     vim.lsp.handlers["textDocument/publishDiagnostics"] = function() end
--   else
--     vim.g.diagnostics_active = true
--     vim.lsp.handlers["textDocument/publishDiagnostics"] = vim.lsp.with(
--       vim.lsp.diagnostic.on_publish_diagnostics, {
--         virtual_text = true,
--         signs = true,
--         underline = true,
--         update_in_insert = false,
--       }
--     )
--   end
-- end
-- 
