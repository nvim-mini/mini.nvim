-- Add project root as full path to runtime path (in order to be able to
-- `require()`) modules from this module
vim.cmd([[let &rtp.=','.getcwd()]])

-- Ensure persistent color scheme (matters after new default in Neovim 0.10)
vim.o.background = 'dark'
require('mini.hues').setup({ background = '#11262d', foreground = '#c0c8cc', autoadjust = false })
vim.g.colors_name = 'minitest-scheme'

-- - Make screenshot tests more robust across Neovim versions
vim.o.ruler = false
vim.o.rulerformat = '%='
vim.o.statusline = '%<%f %l,%c%V'

if vim.fn.has('nvim-0.11') == 1 then
  vim.api.nvim_set_hl(0, 'PmenuMatch', { link = 'Pmenu' })
  vim.api.nvim_set_hl(0, 'PmenuMatchSel', { link = 'PmenuSel' })
end

-- Ensure no custom fold method in Lua files (it interferes with many tests)
vim.cmd('au FileType lua set foldmethod=manual')

-- - Ensure that child process is tested with termguicolors, since 'mini.hues'
--   only works with it. This might matter with screenshot testing.
--   One example is how https://github.com/neovim/neovim/pull/35026 adjusts
--   the behavior based on the presence of `rgb`.
--   NOTE: similar effect can be achieved by adding the following to
--   `child.setup` in 'helpers.lua':
--   `child.api.nvim_ui_attach(child.o.columns, child.o.lines, { rgb=true })`
vim.o.termguicolors = true

-- Create unified log helpers to for testing from inside the child process
local safe_deepcopy = function(x)
  local ok, copy = pcall(vim.deepcopy, x)
  return ok and copy or x
end

_G.log = function(log_name, x)
  if _G._logs == nil then _G._logs = {} end
  if _G._logs[log_name] == nil then _G._logs[log_name] = {} end
  table.insert(_G._logs[log_name], safe_deepcopy(x))
end

_G.get_log = function(log_name) return safe_deepcopy((_G._logs or {})[log_name] or {}) end
_G.get_n_log = function(log_name) return #((_G._logs or {})[log_name] or {}) end

_G.clear_log = function(log_name)
  if _G._logs == nil then _G._logs = {} end
  _G._logs[log_name] = {}
end

_G.with_args_log = function(f, log_name)
  return function(...)
    _G.log(log_name, { ... })
    return f(...)
  end
end

-- Mock `vim.notify` for easier test of how it is used (unless overridden)
local level_names = {}
for k, v in pairs(vim.log.levels) do
  level_names[v] = k
end
vim.notify = function(msg, level, ...)
  -- NOTE: logging level name makes it easier to test (doesn't need an extra
  -- `child.lua_get('vim.log.levels.WARN')`)
  local level_name = level_names[level]
  if level ~= nil and level_name == nil then level_name = 'UNKNOWN' end
  log('notify', { msg, level_name, ... })
end
