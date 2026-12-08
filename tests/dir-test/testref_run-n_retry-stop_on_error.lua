local new_set = MiniTest.new_set

local T = new_set()

local n1 = 0
T['retries until first success'] = new_set({ n_retry = 10 }, {
  test = function()
    n1 = n1 + 1
    _G.log('n_retry', 'try #' .. n1)
    if n1 < 3 then error() end
  end,
})

T['continues even if first tries were errors'] = function()
  _G.log('n_retry', 'continue')
  error()
end

T['should not reach here'] = function() log('not reach') end

return T
