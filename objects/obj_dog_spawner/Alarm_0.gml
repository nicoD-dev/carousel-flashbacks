
instance_create_layer(
	x, y,
	"Instances_player",
	obj_dog);
	
alarm[0] = game_get_speed(gamespeed_fps) * random_range(5, random_range(10, 12));