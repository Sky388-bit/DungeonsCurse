var gui_x = display_get_gui_width() / 2;
var gui_y = display_get_gui_height() / 2;
health_percent = health_points/max_hp
health_fill = 350 * health_percent
if player_in_arena{
	draw_set_colour(c_black)
	draw_set_font(FontForBossTitle)
	draw_text_transformed(gui_x-40, gui_y -115, name, 0.6,0.6,0)
	draw_sprite(spr_Boss_Healthbar_Background, 0, gui_x, gui_y-.5)
	draw_sprite_part(spr_Boss_Healthbar, 0,0,0, health_fill,17, 65.5,0)
	if armor_active{
		draw_sprite_part(spr_Boss_Armor_Bar, 0,0,0, health_fill,17, 65.5,0)
	}
	
} 