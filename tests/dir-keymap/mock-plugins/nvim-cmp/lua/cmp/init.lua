return {
  visible = function()
    log('steps', 'cmp.visible')
    return _G.cmp_visible_res
  end,

  get_selected_entry = function()
    log('steps', 'cmp.get_selected_entry')
    return _G.cmp_get_selected_entry_res
  end,

  select_next_item = function() log('steps', 'cmp.select_next_item') end,
  select_prev_item = function() log('steps', 'cmp.select_prev_item') end,
  confirm = function() log('steps', 'cmp.confirm') end,
}
