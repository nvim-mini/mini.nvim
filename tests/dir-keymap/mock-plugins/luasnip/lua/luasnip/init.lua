return {
  jumpable = function()
    log('steps', 'luasnip.jumpable')
    return _G.luasnip_jumpable_res
  end,

  expandable = function()
    log('steps', 'luasnip.expandable')
    return _G.luasnip_expandable_res
  end,

  jump = function(dir) log('steps', 'luasnip.jump ' .. dir) end,
  expand = function() log('steps', 'luasnip.expand') end,
}
