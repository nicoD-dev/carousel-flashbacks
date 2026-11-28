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

show_debug_message("spd: " + string(spd) + " | hspd: " + string(hspd) + " | vspd: " + string(vspd));

// Function for scoreboard. If touching score object it lets you take a picture
// Funcion de puntaje. Si toca el objeto de puntos permite tomar foto
if photoKey && place_meeting(x, y, obj_bonus_points)
{
	//Calculates how many points to add when touching and pressing photoKey
	//Calcula cuantos puntos hay que agregar al tocar photoKey
	var _pointsEarned = instance_place(x, y, obj_bonus_points);
	if (_pointsEarned != noone)
	{
		points += _pointsEarned.pointsValue;
	}
}