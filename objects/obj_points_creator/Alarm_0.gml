// Creates a new random object from the list every time the alarm starts
// Crea un objeto nuevo random de la lista cada vez que inicia la alarma
instance_create_layer(
	x + 0, y + 0,
	"Instances_points",
	global.spawnable_point_objs[irandom(array_length(global.spawnable_point_objs) - 1)]
	);
// Restarts alarm | Reinicia alarma
alarm[0] = game_get_speed(gamespeed_fps) * 2;