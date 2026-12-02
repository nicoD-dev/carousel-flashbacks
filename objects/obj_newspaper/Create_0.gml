pointsValue = -20;
characterEnemy = true;
image_xscale = 2;
image_yscale = 2;

// Starts waiting for the paragraph to finish
waitTime = game_get_speed(gamespeed_fps) * 1;
instance_create_layer(x - 10, y, "Instances_player" , obj_paragraph);
alarm[0] = game_get_speed(gamespeed_fps) * 1;

rotatespeed = 2.3;