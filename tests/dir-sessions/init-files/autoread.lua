-- Avoid hit-enter-prompt
vim.o.cmdheight = 10
-- Avoid storing unnecessary data (also sometimes avoid hit-enter-prompt)
vim.o.swapfile = false

-- Re-implement test logging from 'scripts/minimal_init.lua'
_G._logs = { events = {}, notify = {} }
_G.log = function(log_name, x) table.insert(_G._logs[log_name], x) end
_G.get_log = function(log_name) return _G._logs[log_name] end
_G.clear_log = function(log_name) _G._logs[log_name] = {} end
vim.notify = function(...) log('notify', { ... }) end

-- Track session relevant events to test that they are triggered
local f = function(ev) log('events', ev.event) end
local events = vim.fn.has('nvim-0.12') == 1 and { 'SessionLoadPre', 'SessionLoadPost' } or { 'SessionLoadPost' }
vim.api.nvim_create_autocmd(events, { callback = f })

vim.cmd('set rtp+=.')
require('mini.sessions').setup({ autoread = true, autowrite = false, directory = 'tests/dir-sessions/local' })
