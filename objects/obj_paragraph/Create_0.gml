
// Object meant to paragraph when certain enemies will come on screen
// Objeto que anticipa cuando ciertos enemigos entran a la pantalla

// Amount of times it flickers before dissapearing 
// Cantidad de veces que titila antes de desaparecer
sprite_flicker = 8;

// Initial variables | Variables iniciales
image_xscale = 1;
image_yscale = 1;
hspeed = -3


wind_sound = audio_play_sound(snd_wind, 9, true, 0.7, 0, random_range(1, 1.7))
alarm[0] = game_get_speed(gamespeed_fps) * 0.4;