#macro INVENTORY_SLOTS 12
rowLength = 3
inventory = array_create(INVENTORY_SLOTS, -1)
randomize()

displayed = false



closing_anim_length = 7
current_close_anim_frame = 0
current_open_anim_frame = 0
open_anim_length = 7;             

closing = false
opening = false

function OpenInventory() {
    if (!displayed) {
        displayed = true;
        anim_state = 1;      
        anim_timer = 0;
        global.InventoryOpen = true;
    } else {
        displayed = false;
        anim_state = 0;
        global.InventoryOpen = false;
    }
}

global.boots_picked_up = false
global.orb_picked_up = false