// Creates a new cotton candy
// Crea un objeto algodon de azucar

if irandom_range(1, 60) == 1 && obj_PlayerPointer.points >= 200
{
instance_create_layer(
	x + 0, y + 0,
	"Instances_player",
	obj_cotton_candy
	);
}
// Restarts alarm | Reinicia alarma
alarm[0] = game_get_speed(gamespeed_fps) * 2;