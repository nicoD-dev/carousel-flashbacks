


// ---------- Movement ----------
//Uses script for key detection variables
//Usa script con deteccion de teclas
scr_PlayerInputs();


// Code for when movement keys are pressed, up or down (not both), left or right (not both)
// Codigo para cuando se presionan botones de movimiento, arriba o abajo (no ambos), izquierda o derecha (no ambos)
if (upKey xor downKey or leftKey xor rightKey)
{
	// First we find where the player is going
	// Primero encontramos a donde se dirige el jugador
	var _dir = point_direction(0, 0, rightKey - leftKey, downKey - upKey);
	
	// Turns total speed into horizontal and vertical, avoiding diagonal speed issues
	// Separa velocidad en horizontal y vertical, evitando problemas de velocidad diagonal
	hspd = lengthdir_x(spd, _dir);
	vspd = lengthdir_y(spd, _dir);
	
} else 
// Speed is reset when no keys are pressed
// Velocidad se reinicia cuando no se presiona nada
{hspd = 0; vspd = 0;}

// Movement is executed based on defined H and V speed
// Se mueve basandose en la velocidad H y V definidas
x += hspd;
y += vspd;


// Debug message to test speed | Mensaje debug para testear velocidad
//show_debug_message("spd: " + string(spd) + " | hspd: " + string(hspd) + " | vspd: " + string(vspd));




// -------- Photo function ----------

// Score calculation when pressing photoKey
// Calcula puntaje al presionar photoKey
if photoKey && CameraCooldown <= 0 && CamUseLeft > 0
{
	
	// Sets the cooldown to be 1/2 second, based on the target FPS
	// Pone el cooldown a 1/2 segundo, basandose en los FPS apuntados
	CameraCooldown = game_get_speed(gamespeed_fps) * 0.5;
	
	// Sets a count of total objects on a picture and the points earned from that
	// Crea una cuenta del total de objetos en la foto y los puntos que dan
	var _count = 0;
	var _pointsEarned = 0;
	var _hasEnemy = false; // Checks if an "enemy" was on the photo | Chequea si hay un "enemigo" en la foto"
	
	// Checks interaction with every active instance of obj_bonus_points (and it's children)
	// Chequea interaccion con todas las instancias de obj_bonus_points (y sus hijos)
	with (obj_points_parent)
	{
		// This code is affecting obj_bonus_points, so "other" is the player object
		// Este codigo afecta a obj_bonus_points, por lo que "other" es el jugador
		if (place_meeting(x, y, other))
		{
			_pointsEarned += pointsValue; // Adds earned points per photo to a total | Agrega los puntos por foto a un total
			_count ++; // +1 object to count | +1 objeto al contador
			
			if characterEnemy == true
			{
				_hasEnemy = true;
			}	
		}
	}
	
	
	
	// If there's multiple objects on a photo, it sets a multiplier
	// Si hay varios objetos en una foto, agrega un multiplicador
	if _count > 1 && !_hasEnemy
	{
			var _multiplier = 1.2;
			_pointsEarned *= _multiplier;
		
	}
	// Ternary operator checks if _hasEnemy is true, and gives a different camera sound pitch
	if _hasEnemy ? audio_play_sound(snd_camera_bad, 5, false) : audio_play_sound(snd_camera_good, 5, false)
	
	// Adds the points | Agrega los puntos
		points += round(_pointsEarned);
		CamUseLeft--;
		if points < 0 {points = 0}
}
if (CameraCooldown > 0)
{
	CameraCooldown--;
}
