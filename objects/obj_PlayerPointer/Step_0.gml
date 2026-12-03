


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
	
	// Turns total speed into horizontal and vertical, avoiding diagonal speed issues. Uses lerp to gradually approach desired speed
	// Separa velocidad en horizontal y vertical, evitando problemas de velocidad diagonal. Usa lerp para acelerar gradualmente
	hspd = lerp(hspd, lengthdir_x(spd, _dir), 0.2);
	vspd = lerp(vspd, lengthdir_y(spd, _dir), 0.2);
	
} else 
// Decelerates when no keys are pressed
// Desacelera cuando no se presiona nada
{hspd = lerp(hspd, 0, 0.2); vspd = lerp(vspd, 0, 0.2);}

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
			// Check if this object adds camera uses | Chequea si este objeto suma usos de camara
			if (variable_instance_exists(id, "cam_refill"))
			{
				other.CamUseLeft += cam_refill;
				cam_refill = 0;
			}
			// checks variable if the other object is a one time use "bonus"
			// Chequea variable de si el otro objeto se usa una sola vez
			if (variable_instance_exists(id, "one_time") && one_time)
			{
				pointsValue = 0;
				one_time = false;
			}
			// Checks if the object has the x2 score multiplier variable
			if (variable_instance_exists(id, "x2_used") && x2_used == false)
			{
				x2_used = true;
				other.x2multTimer = game_get_speed(gamespeed_fps) * 60;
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
	if (x2multTimer > 0 && _pointsEarned > 0) {_pointsEarned*=2}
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

if (CamUseLeft > CamMaxUse)
{
	CamUseLeft = CamMaxUse;
}
x2multTimer--;


// Limits the max and min X and Y so that the player doesn't go off screen
// Limita el max y min X e Y para que el jugador no se salga de la pantalla
x = clamp(x, sprite_width / 2, room_width - sprite_width / 2)
y = clamp(y, sprite_height / 2, room_height - sprite_height / 2)


// Inside the Player's Step event, right after CamUseLeft-- and points += ...
if (CamUseLeft <= 0)
{
    // Save the final score immediately before leaving the room
    global.final_score = points; 
    
    room_goto(EndRoom);
}
