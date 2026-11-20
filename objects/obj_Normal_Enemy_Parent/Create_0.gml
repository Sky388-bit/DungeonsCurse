x_precise = x
y_precise = y

body_mask = noone

state = "idle"
is_hurt = false
is_dying = false

my_path = path_add()
path_step = 1
has_path = false
randomise()
repath_timer = irandom(20)



alarm[0] = game_get_speed(gamespeed_fps) * scan_timer

normal_move_speed = move_spd

walkEmitter = audio_emitter_create();
audio_emitter_falloff(walkEmitter, 100, 400, 1);
walkSoundId = -1;