// Creates a new balloon
// Crea un globo nuevo
if (irandom(39) == 1) && obj_PlayerPointer.points >= 30
{
instance_create_layer(
	x + 0, y + 0,
	"Instances_points",
	obj_balloon
	);
}
alarm[0] = game_get_speed(gamespeed_fps) * 1;