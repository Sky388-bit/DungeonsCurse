//Health and Mana
#region
health_ratio = global.PlayerHealth / 100
mana_ratio = global.PlayerMana / 100 
stamina_ratio = global.PlayerStamina /100


health_fill = 40 * health_ratio
src_y= 45 - health_fill

mana_fill = 40 *mana_ratio
src_y_mana = 45 - mana_fill

dest_y = 217 + src_y;
dest_y_mana = 217 + src_y_mana

stamina_fill = 16 * stamina_ratio
src_y_stam = 21 - stamina_fill
dest_y_stam = 217 + src_y_stam

//health
draw_sprite(spr_Empty_Orb, 0, 45, 241)
draw_sprite_part(
    spr_Health_Orb,
    0,
    0, src_y,        
    40, health_fill,     
    21, dest_y       
);

//mana
draw_sprite_part(
    spr_Mana_Orb,
    0,
    0, src_y_mana,        
    45, mana_fill,      
    21, dest_y_mana      
);

draw_sprite(spr_Health_Holder, 0, 29, 241)

#endregion

//Food
draw_sprite(spr_Food_Meter, food_sprite, 90, 249)

//stamina
var stam_x = 125;
var stam_y = 249;
var stam_w = 32;
var stam_h = 32;

var stam_fill  = floor(stam_h * stamina_ratio);
var stam_src_y = stam_h - stam_fill;

// where the back sprite's top-left corner actually ends up on screen
var back_left = stam_x - sprite_get_xoffset(spr_stam_back);
var back_top  = stam_y - sprite_get_yoffset(spr_stam_back);

draw_sprite(spr_stam_back, 0, stam_x, stam_y);

draw_sprite_part(
    spr_stam_front,
    0,
    0, stam_src_y,
    stam_w, stam_fill,
    back_left, back_top + stam_src_y
);

//Map
if map_shown{
	gui_x = display_get_gui_width() /2
	gui_y = display_get_gui_height() /2
	draw_sprite(spr_Map, 0, gui_x, gui_y)	
}