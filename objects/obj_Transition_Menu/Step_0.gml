switch (fade_state) {
    case 1: 
        fade_alpha += fade_speed
        if fade_alpha >= 1 {
            fade_alpha = 1
            current_pic = (current_pic + 1) mod sprite_get_number(spr_menu) 
            fade_state = 2
        }
        break

    case 2:
        fade_alpha -= fade_speed
        if fade_alpha <= 0 {
            fade_alpha = 0
            fade_state = 0
            alarm[0] = game_get_speed(gamespeed_fps) * 2 
        }
        break
}