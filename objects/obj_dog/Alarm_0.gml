// Stops initial scroll on screen | Detiene scroll inicial hacia la pantalla
dog_go_up = false;

// Cambia de pose | Changes pose
image_index = 1;

// In 1.3 seconds, next action is executed | En 1.3 segundos ejecuta proxima accion
alarm[1] = game_get_speed(gamespeed_fps) * (abs(dog_jump_height) / 15);

