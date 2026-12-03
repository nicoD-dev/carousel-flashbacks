// Inherit the parent event
event_inherited();

image_index = 0;

// Sets the dog as an enemy/obstacle | Pone al perro como un enemigo/obstaculo
characterEnemy = true;
image_xscale = 2;
image_yscale = 2;
pointsValue = -30;

// Sets variables for the dog to move up when spawning, jump a random height, and to rotate when falling
// Setea variables para que el perro se mueve hacia arriba al spawnear, salte una altura random, y rote al caer
dog_go_up = true;
dog_rotate = false;
dog_jump_height = random_range(-18, -27);
dog_jumping = false;


// Wait 1/2 second to activate the alarm (based on room speed) and start the path
// Espera medio segundo para activar la alarma (basada en la velocidad de room) e iniciar el path
alarm[0] = game_get_speed(gamespeed_fps) * 0.5;

bark_count = 0;

alarm[2] = game_get_speed(gamespeed_fps) * 0.5;

