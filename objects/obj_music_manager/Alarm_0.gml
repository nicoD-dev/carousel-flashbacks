// restarts alarm every frame until it detects it should change song
if instance_exists(obj_PlayerPointer) && obj_PlayerPointer.x2multTimer > 0
{
	audio_stop_sound(current_bgm)
	current_bgm = snd_multiplier_theme;
	audio_play_sound(current_bgm, 1, true)
	alarm[1] = 1;
} else {alarm[0] = 1}