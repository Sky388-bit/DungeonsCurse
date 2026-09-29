#macro INVENTORY_SLOTS 12
rowLength = 6
inventory = array_create(INVENTORY_SLOTS, -1)
randomize()

displayed = false

global.InventoryOpen = false