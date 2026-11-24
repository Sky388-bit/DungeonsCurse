function InventorySearch(rootObject, itemType){
	for(var i = 0; i < INVENTORY_SLOTS; i+=1){
		var _slot = rootObject.inventory[i]
		if(_slot != -1 and _slot.itemId == itemType){
			return i	
		}
	}
	return -1
}

function InventoryFindEmpty(rootObject){
	for(var i = 0; i < INVENTORY_SLOTS; i+=1){
		if(rootObject.inventory[i] == -1) return i
	}
	return -1
}

function InventoryRemove(rootObject, itemType, amount = 1){
	var _slot = InventorySearch(rootObject, itemType)
	if(_slot != -1){
		with (rootObject){
			inventory[_slot].amount -= amount
			if(inventory[_slot].amount <= 0) inventory[_slot] = -1
		}
		return true
	}
	else{
		return false
	}
}

function InventoryAdd(rootObject, itemType, amount = 1){
	var _def = global.itemDefs[? itemType]
	if(_def == undefined) return false

	var _slot = InventorySearch(rootObject, itemType)
	if(_slot != -1 and rootObject.inventory[_slot].amount < _def.maxStack){
		with (rootObject) inventory[_slot].amount = min(inventory[_slot].amount + amount, _def.maxStack)
		return true
	}

	_slot = InventoryFindEmpty(rootObject)
	if(_slot != -1){
		with (rootObject) inventory[_slot] = { itemId: itemType, amount: amount }
		return true
	}
	else{
		return false
	}
}

function InventorySwap(objectFrom, slotFrom, objectTo, slotTo){
	if global.InventoryOpen == true{
		var _itemFrom = objectFrom.inventory[slotFrom]
		objectFrom.inventory[slotFrom] = objectTo.inventory[slotTo]
		objectTo.inventory[slotTo] = _itemFrom
	}
}

function InventoryDrop(rootObject, slot){
	if global.InventoryOpen == true{
	    var _slotData = rootObject.inventory[slot]
	    if (_slotData == -1) return false

	    var _def = global.itemDefs[? _slotData.itemId]
	    if (_def == undefined) {
	        show_debug_message("InventoryDrop: no item def for itemId " + string(_slotData.itemId))
	        return false
	    }

	    var objId = _def.objectName
	    if (objId != noone){
	        var _inst = instance_create_layer(obj_Player.x, obj_Player.y, "Instances", objId)
	        _inst.itemId = _slotData.itemId
	        _inst.amount = _slotData.amount
			show_debug_message("item dropped")
	    }

	    with (rootObject) inventory[slot] = -1
	    return true
	}
}

function InventoryConsume(rootObject, slot){
	if global.InventoryOpen == true{
	    var _slotData = rootObject.inventory[slot]
	    if (_slotData == -1) return false

	    var _def = global.itemDefs[? _slotData.itemId]
	    if (!_def.consumable) return false
		if _def.id == "potion"{
			audio_play_sound(snd_potion, 2,false)	
		}
		else{
			audio_play_sound(snd_Player_Eat, 4, false)	
		}
	    _slotData.amount -= 1
		global.PlayerHealth = clamp(global.PlayerHealth + _def.healthValue, 0, 100)
		global.PlayerHunger = clamp(global.PlayerHunger + _def.foodValue, 0, 100)
		global.PlayerMana += clamp(global.PlayerMana + _def.manaValue, 0, 100)
	    if (_slotData.amount <= 0) {
	        with (rootObject) inventory[slot] = -1
	    }
		
	    return true
	}
}

function InventoryUsePotion(rootObject){
	if instance_exists(rootObject){	
		var _i = InventorySearch(rootObject, "potion")
		if _i != -1{
		    var _slotData = rootObject.inventory[_i]
		    if (_slotData == -1) return false

		    var _def = global.itemDefs[? _slotData.itemId]
		    if (!_def.consumable) return false
			
			if global.PlayerHealth >= 100 return false
			
		    _slotData.amount -= 1
			global.PlayerHealth = clamp(global.PlayerHealth + _def.healthValue, 0, 100)
			audio_play_sound(snd_potion, 2,false)
		    if (_slotData.amount <= 0) {
		        with (rootObject) inventory[_i] = -1
		    }
		
		    return true
		}
	}
}

