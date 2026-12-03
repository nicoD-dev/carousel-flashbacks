// Creates a new balloon with a 1 in 40 chance if the player has over 50 points
// Crea un globo nuevo con una chance de 1 en 40 si el jugador tiene mas de 50 puntos
if (irandom(39) == 1) && obj_PlayerPointer.points >= 50
{
instance_create_layer(
	x + 0, y + 0,
	"Instances_points",
	obj_balloon
	);
}
alarm[0] = game_get_speed(gamespeed_fps) * 1;