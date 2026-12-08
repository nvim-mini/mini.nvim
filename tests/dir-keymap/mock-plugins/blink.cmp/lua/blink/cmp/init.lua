return {
  is_menu_visible = function()
    log('steps', 'blink.is_menu_visible')
    return _G.blink_is_menu_visible_res
  end,

  get_selected_item = function()
    log('steps', 'blink.get_selected_item')
    return _G.blink_get_selected_item_res
  end,

  select_next = function() log('steps', 'blink.select_next') end,
  select_prev = function() log('steps', 'blink.select_prev') end,
  accept = function() log('steps', 'blink.accept') end,
}
