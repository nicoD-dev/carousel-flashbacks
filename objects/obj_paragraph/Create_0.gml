
// Object meant to paragraph when certain enemies will come on screen
// Objeto que anticipa cuando ciertos enemigos entran a la pantalla

// Amount of times it flickers before dissapearing 
// Cantidad de veces que titila antes de desaparecer
sprite_flicker = 8;

// Initial variables | Variables iniciales
image_xscale = 2;
image_yscale = 2;
hspeed = -3


wind_sound = audio_play_sound(snd_wind, 9, true)
alarm[0] = game_get_speed(gamespeed_fps) * 0.4;