//path_start(Path_up_down, 3, path_action_reverse, false)


// ---------- Reusable spawner up-down code ------------------
// Distance from the screen border to start changing direction
// Distancia del borde para iniciar cambio de direccion
screenMarginY = 150;
vspeed = 6;
alarm[0] = game_get_speed(gamespeed_fps) * random_range(3, 8);