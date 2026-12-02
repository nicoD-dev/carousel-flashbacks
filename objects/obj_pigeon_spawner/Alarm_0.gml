// Creates a new pigeon
// Crea una paloma nueva
instance_create_layer(
	x + 0, y + 0,
	"Instances_points",
	obj_pigeon
	);
alarm[0] = game_get_speed(gamespeed_fps) * random_range(3, 8);