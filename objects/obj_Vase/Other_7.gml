image_speed = 0
image_index = 2

choice = irandom(4)
switch choice{
	case 0:
		instance_create_layer(x, y, "Instances", obj_Apple)
		break
	
	case 1:
		instance_create_layer(x, y, "Instances", obj_Bread)
		break
	
	case 2:
		instance_create_layer(x, y, "Instances", obj_Mushroom)
		break
		
	case 3:
		instance_create_layer(x, y, "Instances", obj_Potion)
		break
	case 4:
		break
}