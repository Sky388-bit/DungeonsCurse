if openable{
	if not open{
		image_index = 1	
		open = true
		if not beenOpenned{
			beenOpenned = true
			instance_create_layer(x, y+20, "Instances", item_name)
		}
		
	}
}