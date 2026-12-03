// Creates a new butterfly
// Crea una mariposa nueva
if (irandom(69) == 0) && obj_PlayerPointer.points >= 180
{
instance_create_layer(
	x + 0, y + 0,
	"Instances_points",
	obj_butterfly
	);
}
alarm[0] = game_get_speed(gamespeed_fps) * 1;