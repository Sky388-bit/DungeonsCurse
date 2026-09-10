if(itemDrag != -1)
{
	var _def = global.itemDefs[? itemDrag.itemId];
	draw_set_alpha(0.5)
	draw_sprite(_def.sprite, 0, device_mouse_x_to_gui(0), device_mouse_y_to_gui(0))
	draw_set_alpha(1.0)
}

if (contextMenuOpen) {
    var _rowHeight = 12
    var _width = 50
    var _count = array_length(contextMenuOptions)

    draw_rectangle_color(
        contextMenuX, contextMenuY,
        contextMenuX + _width, contextMenuY + _rowHeight * _count,
        c_black, c_black, c_black, c_black, false
    )

    for (var i = 0; i < _count; i++) {
        var _yy = contextMenuY + i * _rowHeight
        var _hover = point_in_rectangle(
            device_mouse_x_to_gui(0), device_mouse_y_to_gui(0),
            contextMenuX, _yy, contextMenuX + _width, _yy + _rowHeight
        )
        draw_set_color(_hover ? c_ltgray : c_white)
        draw_set_font(Font1)
		draw_text(contextMenuX + 8, _yy + 4, contextMenuOptions[i])
		draw_set_font(Font2)
    }
    draw_set_color(c_white)
}