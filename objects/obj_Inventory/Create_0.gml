#macro INVENTORY_SLOTS 12
rowLength = 3
inventory = array_create(INVENTORY_SLOTS, -1)
randomize()

displayed = false

global.InventoryOpen = false

anim_state = 0;              // 0 = closed, 1 = opening, 2 = open
anim_timer = 0;              // counts frames while opening
anim_length = 8;             // number of frames in opening sprite
anim_fps = 8;               // playback speed (frames per second)
spr_opening = spr_spellbook_opening;    // sprite with opening animation
spr_opened  = spr_spellbook;  // sprite to show when open (static)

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

