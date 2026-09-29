inventoryHover = -1
slotHover = -1
inventoryDrag = -1
slotDrag = -1
itemDrag = -1

// obj_Mouse Create event
contextMenuOpen = false
contextMenuObject = noone
contextMenuSlot = -1
contextMenuOptions = []
contextMenuX = 0
contextMenuY = 0

mouseOver = function(){
	slotHover = -1
	inventoryHover = -1
	var gui_x = display_get_gui_width() / 4;
	var gui_y = display_get_gui_height() / 4;

	var mx = device_mouse_x_to_gui(0)
	var my = device_mouse_y_to_gui(0)
	with (obj_Inventory){
		if(point_in_rectangle(
			mx,
			my,
			gui_x,
			gui_y,
			gui_x + 12 + rowLength*36,
			gui_y +12+(((INVENTORY_SLOTS-1) div rowLength) +1)*38)
			){
				for(var i = 0; i < INVENTORY_SLOTS; i+=1){
					var xx = gui_x + (i mod rowLength) * 36 + 2
					var yy = gui_y + (i div rowLength) * 36 + 2
					
					if(point_in_rectangle(mx, my, xx, yy, xx+32,yy+32)){
						other.slotHover = i
						other.inventoryHover = id
					}
				}
				
		}
	}
}


stateFree = function(){
	mouseOver()
	if global.InventoryOpen == true{
		if(mouse_check_button(mb_left)) and (slotHover != -1) and (inventoryHover.inventory[slotHover] != -1)
		{
			state = stateDrag;
			itemDrag =  inventoryHover.inventory[slotHover]
			inventoryDrag = inventoryHover
			slotDrag = slotHover
		}
	}
}


stateDrag = function(){
	mouseOver()
	if global.InventoryOpen == true{
		if(!mouse_check_button(mb_left)){
			if(slotHover != -1) InventorySwap(inventoryDrag, slotDrag, inventoryHover, slotHover)
		
			state = stateFree
			itemDrag = -1
			inventoryDrag = -1
			slotDrag = -1
		}
	}
}

state = stateFree