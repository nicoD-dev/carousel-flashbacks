// Inherit the parent event
event_inherited();

image_xscale = 3;
image_yscale = 3;
pointsValue = 7;
// Wait 1 second to activate the alarm (based on room speed) and start the path
// Espera un segundo para activar la alarma (basada en la velocidad de room) e iniciar el path
alarm[0] = game_get_speed(gamespeed_fps) * 2;



