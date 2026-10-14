#macro INVENTORY_SLOTS 12
rowLength = 3
inventory = array_create(INVENTORY_SLOTS, -1)
randomize()

displayed = false

global.InventoryOpen = false

closing_anim_length = 7
current_close_anim_frame = 0
current_open_anim_frame = 0
open_anim_length = 7;             

closing = false
opening = false

function OpenInventory() {
    if (!displayed) {
        displayed = true;
        anim_state = 1;      // start opening
        anim_timer = 0;
        global.InventoryOpen = true;
    } else {
        // close instantly or play a closing animation if you have one
        displayed = false;
        anim_state = 0;
        global.InventoryOpen = false;
    }
}

