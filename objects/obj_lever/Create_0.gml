canPull = false
image_speed = 0
function toggle(){
	if !global.puzzle_torch_solved{
		if image_index == 1{
			image_index = 0	
			with obj_puzzle_torch{
				if link_id = other.link_id1{
					self.toggle()
				}
				else if link_id = other.link_id2{
					self.toggle()
				}
			}
			global.puzzle_torch_solved = scr_count_active_torches()
		}
		else{
			image_index = 1	
			with obj_puzzle_torch{
				if link_id = other.link_id1{
					self.toggle()
				}
				else if link_id = other.link_id2{
					self.toggle()
				}
			}
			global.puzzle_torch_solved = scr_count_active_torches()
		} 	
	}
}