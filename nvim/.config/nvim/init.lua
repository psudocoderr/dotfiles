--[[

=====================================================================
==================== READ THIS BEFORE CONTINUING ====================
=====================================================================
========                                    .-----.          ========
========         .----------------------.   | === |          ========
========         |.-""""""""""""""""""-.|   |-----|          ========
========         ||                    ||   | === |          ========
========         ||   KICKSTART.NVIM   ||   |-----|          ========
========         ||                    ||   | === |          ========
========         ||                    ||   |-----|          ========
========         ||:Tutor              ||   |:::::|          ========
========         |'-..................-'|   |____o|          ========
========         `"")----------------(""`   ___________      ========
========        /::::::::::|  |::::::::::\  \ no mouse \     ========
========       /:::========|  |==hjkl==:::\  \ required \    ========
========      '""""""""""""'  '""""""""""""'  '""""""""""'   ========
========                                                     ========
=====================================================================
=====================================================================


-- Set <space> as the leader key
-- NOTE: Must happen before plugins are loaded (otherwise the wrong leader will be used)


]]

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Import and load your options file
require('core.options')
require('core.keymaps')

-- force https
vim.g.git_protocol = 'https'

-- [[ Install `lazy.nvim` plugin manager ]]
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  local out = vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath }
  if vim.v.shell_error ~= 0 then
    error('Error cloning lazy.nvim:\n' .. out)
    end
    end
    vim.opt.rtp:prepend(lazypath)

    -- [[ Configure and install plugins ]]
    require('lazy').setup({ { import = 'plugins' } }, {
      ui = {
        -- If you are using a Nerd Font, set icons to an empty table, otherwise define a unicode icons table
        icons = vim.g.have_nerd_font and {} or {
          cmd = '⌘',
          config = '🛠',
          event = '📅',
          ft = '📂',
          init = '⚙',
          keys = '🗝',
          plugin = '🔌',
          runtime = '💻',
          require = '🌙',
          source = '📄',
          start = '🚀',
          task = '📌',
          lazy = '💤 ',
        },
      },
--       require("tools.undotree"),
--       require("tools.neotree"),
    })

    -- The line beneath this is called `modeline`. See `:help modeline`
    -- vim: ts=2 sts=2 sw=2 et
