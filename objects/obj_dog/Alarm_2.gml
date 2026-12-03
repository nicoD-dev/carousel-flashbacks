
// Plays a sound and adds to the total bark count || Reproduce un sonido y suma al contador de ladridos
audio_play_sound(snd_bark,10,false, 1, 0, random_range(1, 2.4))
bark_count++;
if bark_count < 2{alarm[2] = game_get_speed(gamespeed_fps) * 0.2}