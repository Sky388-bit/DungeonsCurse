x_precise = x
y_precise = y

state = "idle"
is_hurt = false
is_dying = false
is_comboing = false

my_path = path_add()
path_step = 1
has_path = false
randomise()
repath_timer = irandom(20)

player_in_arena = false
spawn_point_x = x
spawn_point_y = y
fightbox_posx = x + 400
fightbox_posy = y + 320
fightbox_negx = x - 400
fightbox_negy = y - 320

armor_active =false
normal_move_speed = move_spd

dead = false

alarm[0] = game_get_speed(gamespeed_fps) * scan_timer

walkEmitter = audio_emitter_create();
audio_emitter_falloff(walkEmitter, 100, 400, 1);
walkSoundId = -1;