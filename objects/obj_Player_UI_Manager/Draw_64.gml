draw_set_font(Font2)

//draw_text(cam_width/48, 15,"Player Attacking: " + string(obj_Player.playerAttacking))

//draw_text(cam_width/48, 30,"Player hittable: " + string(global.can_hit_player))
/*
draw_text(cam_width/48, 45,"Hunger: " + string(global.PlayerHunger))
draw_text(cam_width/48, 60,"Stamina: " + string(global.PlayerStamina))
*/
//Health and Mana
#region
health_ratio = global.PlayerHealth / 100
mana_ratio = global.PlayerMana / 100 

health_fill = 40 * health_ratio
src_y= 45 - health_fill

mana_fill = 40 *mana_ratio
src_y_mana = 45 - mana_fill

dest_y = 217 + src_y;
dest_y_mana = 217 + src_y_mana
draw_sprite(spr_Empty_Orb, 0, 45, 241)
draw_sprite_part(
    spr_Health_Orb,
    0,
    0, src_y,        // source x,y
    40, health_fill,      // width, height to draw
    21, dest_y       // destination x,y
);

draw_sprite_part(
    spr_Mana_Orb,
    0,
    0, src_y_mana,        // source x,y
    45, mana_fill,      // width, height to draw
    21, dest_y_mana       // destination x,y
);

draw_sprite(spr_Health_Holder, 0, 29, 241)

#endregion

//Food
draw_sprite(spr_Food_Meter, food_sprite, 90, 249)