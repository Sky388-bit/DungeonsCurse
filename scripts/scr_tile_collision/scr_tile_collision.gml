function scr_tile_collision(x,y){
	return tilemap_get_at_pixel(tilemap, x, y) != 0;
}