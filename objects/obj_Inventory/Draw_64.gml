if(displayed){
	var gui_x = display_get_gui_width() / 4;
	var gui_y = display_get_gui_height() / 4;

	draw_sprite_stretched(
		spr_Inventory_Background,
		0,
		gui_x,
		gui_y,
		12+rowLength*36,
		12+(((INVENTORY_SLOTS-1) div rowLength) +1)*38
	);
	
	for(var i =0; i < INVENTORY_SLOTS; i+=1){
		var xx = gui_x + (i mod rowLength) * 36 + 24
	    var yy = gui_y + (i div rowLength) * 36 + 25
		var hover = (obj_Mouse.inventoryHover == id) and (obj_Mouse.slotHover == i)
		draw_sprite(spr_Inventory_Boxes, hover, xx, yy)
		var _slot = inventory[i];
		if(_slot != -1){
			var _def = global.itemDefs[? _slot.itemId];
			var alpha = 1.0;
			if ((obj_Mouse.inventoryDrag == id) and (obj_Mouse.slotDrag == i)) alpha = 0.5;

			draw_set_alpha(alpha);
			draw_sprite(_def.sprite, 0, xx, yy);
			draw_set_alpha(1.0);

			if (_slot.amount > 1) {
				draw_set_halign(fa_right);
				draw_set_valign(fa_top);

				// outline for readability over the sprite
				draw_set_color(c_black);
				draw_text(xx + 17, yy - 17, string(_slot.amount));
				draw_set_color(c_white);
				draw_text(xx + 18, yy - 18, string(_slot.amount));

				// reset so nothing else in this Draw event inherits these settings
				draw_set_halign(fa_left);
				draw_set_valign(fa_top);
				draw_set_color(c_white);
			}
		}
	}
}