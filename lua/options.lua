-- See `:help vim.opt`
-- NOTE: You can change these options as you wish!
--  For more options, you can see `:help option-list`

-- Make line numbers default
vim.opt.number = true
-- You can also add relative line numbers, to help with jumping.
--  Experiment for yourself to see if you like it!
-- vim.opt.relativenumber = true

-- Enable mouse mode, can be useful for resizing splits for example!
vim.opt.mouse = 'a'

-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false

-- Herdr supports OSC 52 writes even if Neovim cannot detect them through the pane.
-- This is a fallback; Neovim still prefers a native clipboard provider.
if vim.env.TERM_PROGRAM == 'herdr' then
  local features = vim.g.termfeatures or {}
  if features.osc52 == nil then
    features.osc52 = true
    vim.g.termfeatures = features
  end
end

-- Mirror yanks without setting 'clipboard', so plain `p` still uses the unnamed register.
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Copy yanks to the system clipboard',
  group = vim.api.nvim_create_augroup('clipboard-yank', { clear = true }),
  callback = function()
    local event = vim.v.event
    if event.operator == 'y' and event.regname ~= '+' and vim.fn.has 'clipboard' == 1 then
      vim.fn.setreg('+', event.regcontents, event.regtype)
    end
  end,
})

-- Enable break indent
vim.opt.breakindent = true

-- Save undo history
vim.opt.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = 'yes'

-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
vim.opt.timeoutlen = 300

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- Preview substitutions live, as you type!
vim.opt.inccommand = 'split'

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 10

vim.o.termguicolors = true
