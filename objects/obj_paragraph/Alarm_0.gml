

if sprite_flicker > 0
{	
	// if visible is true, it gets set to false, and viceversa
	// Si es visible, se hace invisible, y viceversa
	visible = visible == true ? false : true;
	alarm[0] = game_get_speed(gamespeed_fps) * 0.1;
	sprite_flicker--;
	x -= 0.5;
	
} else if sprite_flicker <= 0 
{
	visible = false;
	hspeed = 0;
	audio_sound_loop(wind_sound, false);
}
if !audio_is_playing(wind_sound){instance_destroy()}