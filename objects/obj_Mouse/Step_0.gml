state()
if !global.InventoryOpen{
	contextMenuOpen = false
}
if (mouse_check_button_pressed(mb_right) and global.InventoryOpen) {
    if (inventoryHover != -1 and slotHover != -1) {
        var _slot = inventoryHover.inventory[slotHover]
        if (_slot != -1) {
            var _def = global.itemDefs[? _slot.itemId]
            var _options = ["Drop"]
            if (_def.consumable) array_insert(_options, 0, "Consume")

            contextMenuOpen = true
            contextMenuObject = inventoryHover
            contextMenuSlot = slotHover
            contextMenuOptions = _options
            contextMenuX = device_mouse_x_to_gui(0)
            contextMenuY = device_mouse_y_to_gui(0)
        }
    } else {
        contextMenuOpen = false // right-clicked elsewhere, close menu
    }
}

if (contextMenuOpen and mouse_check_button_pressed(mb_left)) {
    var _rowHeight = 12
    var _width = 48
    var _count = array_length(contextMenuOptions)
    var _clickedSomething = false

    for (var i = 0; i < _count; i++) {
        var _yy = contextMenuY + i * _rowHeight
        if (point_in_rectangle(
            device_mouse_x_to_gui(0), device_mouse_y_to_gui(0),
            contextMenuX, _yy, contextMenuX + _width, _yy + _rowHeight
        )) {
            _clickedSomething = true
            var _option = contextMenuOptions[i]
            var _obj = contextMenuObject
            var _slotIdx = contextMenuSlot

            if (_option == "Drop") {
                InventoryDrop(_obj, _slotIdx)
            } else if (_option == "Consume") {
                InventoryConsume(_obj, _slotIdx)
            }
        }
    }

    contextMenuOpen = false
    if (_clickedSomething) exit
}

if room == Main_Menu_2{
	
}