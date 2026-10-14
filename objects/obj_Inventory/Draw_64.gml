var gui_x = display_get_gui_width() / 2;
var gui_y = display_get_gui_height() / 2;

if closing{
	draw_sprite(spr_spellbook_closing, current_close_anim_frame, gui_x, gui_y - 40)
}
if opening{
	draw_sprite(spr_spellbook_opening, current_open_anim_frame, gui_x, gui_y - 40)
}
else if displayed{
    // book sprite dimensions
    var book_w = sprite_get_width(spr_spellbook);
    var book_h = sprite_get_height(spr_spellbook);

    // top-left corner of book
    var book_left = gui_x - book_w / 2;
    var book_top  = gui_y - book_h / 2;

    // draw book (centered)
    draw_sprite(spr_spellbook, 0, gui_x, gui_y);

    // define page area (adjust these numbers to match your sprite artwork)
    var page_left   = book_left + 36;
    var page_top    = book_top  + 18;
    var page_width  = book_w - 40;
    var page_height = book_h - 36;

    // slot sizing and spacing for 16x16 boxes
    var slot_size = 18;        // sprite size (16x16)
    var slot_spacing = 28;     // distance between slot centers (tweak for padding)
    var half_slot = slot_size / 2;

    // draw inventory slots
    for (var i = 0; i < INVENTORY_SLOTS; i++) {
        // compute center position for each slot
        var col = i mod rowLength;
        var row = i div rowLength;

        var xx = page_left + col * slot_spacing + half_slot;
        var yy = page_top  + row * slot_spacing + half_slot;

        var hover = (obj_Mouse.inventoryHover == id) and (obj_Mouse.slotHover == i);
		
        draw_sprite_ext(spr_Inventory_Boxes, hover, xx, yy, 1, 1, 0, c_white, 0.7);


		
        var _slot = inventory[i];
        if (_slot != -1) {
            var _def = global.itemDefs[? _slot.itemId];
            var alpha = ((obj_Mouse.inventoryDrag == id) and (obj_Mouse.slotDrag == i)) ? 0.5 : 1.0;

            // draw item sprite centered on the slot
            draw_set_alpha(alpha);
            draw_sprite(_def.sprite, 0, xx, yy);
            draw_set_alpha(1.0);

            if (_slot.amount > 1) {
                // draw amount in top-right of the slot
                draw_set_halign(fa_right);
                draw_set_valign(fa_top);

                // outline for readability
                draw_set_color(c_black);
                draw_text(xx + half_slot - 1, yy - half_slot + 1, string(_slot.amount));
                draw_set_color(c_white);
                draw_text(xx + half_slot,     yy - half_slot,     string(_slot.amount));

                // reset draw state
                draw_set_halign(fa_left);
                draw_set_valign(fa_top);
                draw_set_color(c_white);
            }
        }
    }
}
