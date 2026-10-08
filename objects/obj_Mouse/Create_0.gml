// global mouse state defaults (keep these in obj_Mouse Create)
inventoryHover = -1;
slotHover = -1;
inventoryDrag = -1;
slotDrag = -1;
itemDrag = -1;

contextMenuOpen = false;
contextMenuObject = noone;
contextMenuSlot = -1;
contextMenuOptions = [];
contextMenuX = 0;
contextMenuY = 0;

// helper: compute book/page geometry (returns a struct-like map)
function _get_book_page() {
    var gui_x = display_get_gui_width() / 2;
    var gui_y = display_get_gui_height() / 2;

    var book_w = sprite_get_width(spr_spellbook);
    var book_h = sprite_get_height(spr_spellbook);

    var book_left = gui_x - book_w / 2;
    var book_top  = gui_y - book_h / 2;

    // page area offsets must match your Draw GUI values
    var page_left   = book_left + 36;
    var page_top    = book_top  + 18;
    var page_width  = book_w - 40;
    var page_height = book_h - 36;

    return {
        gui_x: gui_x,
        gui_y: gui_y,
        book_left: book_left,
        book_top: book_top,
        book_w: book_w,
        book_h: book_h,
        page_left: page_left,
        page_top: page_top,
        page_width: page_width,
        page_height: page_height
    };
}

// obj_Mouse: mouseOver function
mouseOver = function() {
    slotHover = -1;
    inventoryHover = -1;

    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    // iterate inventory instances and test against their book/page area
    with (obj_Inventory) {
        var geo = _get_book_page();

        // check if mouse is inside the book's page rectangle
        if (point_in_rectangle(mx, my,
            geo.page_left, geo.page_top,
            geo.page_left + geo.page_width, geo.page_top + geo.page_height)) {

            // slot geometry (must match Draw GUI)
            var slot_size = 18;
            var slot_spacing = 28;
            var cols = rowLength;

            for (var i = 0; i < INVENTORY_SLOTS; ++i) {
                var col = i mod cols;
                var row = i div cols;

                // top-left of slot (hitbox)
                var slot_x = geo.page_left + col * slot_spacing;
                var slot_y = geo.page_top  + row * slot_spacing;

                if (point_in_rectangle(mx, my, slot_x, slot_y, slot_x + slot_size, slot_y + slot_size)) {
                    other.slotHover = i;
                    other.inventoryHover = id;
                    break;
                }
            }
        }
    }
}


// obj_Mouse: stateFree
stateFree = function() {
    mouseOver();

    if (global.InventoryOpen == true) {
        // start drag if left button pressed over a valid slot with an item
        if (mouse_check_button(mb_left) && (slotHover != -1) && (inventoryHover != -1)) {
            // ensure the hovered inventory instance actually has an item in that slot
            if (inventoryHover.inventory[slotHover] != -1) {
                state = stateDrag;
                itemDrag = inventoryHover.inventory[slotHover];
                inventoryDrag = inventoryHover;
                slotDrag = slotHover;
            }
        }
    }
}


// obj_Mouse: stateDrag
stateDrag = function() {
    mouseOver();

    if (global.InventoryOpen == true) {
        // on mouse release, swap if hovering a valid slot; otherwise drop back to original
        if (!mouse_check_button(mb_left)) {
            if (slotHover != -1 && inventoryHover != -1) {
                InventorySwap(inventoryDrag, slotDrag, inventoryHover, slotHover);
            }
            // reset drag state
            state = stateFree;
            itemDrag = -1;
            inventoryDrag = -1;
            slotDrag = -1;
        }
    }
}

// initial state
state = stateFree;
