function tile_solid(tmap, xx, yy, half_w, half_h) {
	var _left   = xx - half_w;
	var _right  = xx + half_w;
	var _top    = yy - half_h;
	var _bottom = yy + half_h;
	
	return tilemap_get_at_pixel(tmap, _left, _top)    != 0
	    || tilemap_get_at_pixel(tmap, _right, _top)   != 0
	    || tilemap_get_at_pixel(tmap, _left, _bottom) != 0
	    || tilemap_get_at_pixel(tmap, _right, _bottom)!= 0;
}