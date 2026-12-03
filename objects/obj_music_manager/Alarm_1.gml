if instance_exists(obj_PlayerPointer) && obj_PlayerPointer.x2multTimer <= 0
{
	audio_stop_sound(current_bgm)
	current_bgm =  snd_gameplay_theme;
	audio_play_sound(current_bgm, 1, true)
	alarm[0] = 1;
} else {alarm[1] = 1}