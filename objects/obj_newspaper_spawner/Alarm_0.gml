// Creates a new  object every time the alarm starts
// Crea un objeto nuevo cada vez que inicia la alarma
instance_create_layer(
	x - 5, y,
	"Instances_player",
	obj_newspaper
	);
// Restarts alarm | Reinicia alarma
alarm[0] = game_get_speed(gamespeed_fps) * random_range(2, 7);