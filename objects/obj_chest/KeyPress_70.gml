if openable{
	if not open{
		image_index = 1	
		open = true
		if not beenOpenned{
			beenOpenned = true
			instance_create_layer(x+10, y, "Instances", item_name)
		}
		
	}
	else{
		image_index = 0
		open = false
	}
}