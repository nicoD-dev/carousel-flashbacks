
// Cheat keys used to test Vertical and Horizontal screen movement cap
//if keyboard_check(ord("L")) {vspeed = 7;}
//if keyboard_check(ord("K")) {hspeed = -7;}

// Changes variables that track direction | Cambia las variables que vigilan direccion
if hspeed > 0 {dirHolder = 1} else {dirHolder = -1}
if vspeed > 0 {dirHolderY = 1} else {dirHolderY = -1}

if (riseTimer > 0)
{
	// makes speed the higher of these 2 values, until riseTimer ends
	vspeed = max(vspeed - 0.02, -4);
	riseTimer--;
}

// Changes direction when approaching screen borders
// Cambia direccion al acercarse a los bordes de la pantalla
if x <= screenMarginX && hspeed <= maxspeedX
{
	if hspeed >= -(maxspeedX/2)* 1.5
	{
		hspeed += 0.2
	} else {hspeed += 0.5}
}

if x >= (room_width - screenMarginX) && hspeed >= -maxspeedX
{
	if hspeed <= (maxspeedX/2)* 1.5
	{
		hspeed -= 0.2
	} else {hspeed -= 0.5}
}

if y <= screenMarginY && vspeed <= maxspeedY
{
	if vspeed >= -(maxspeedY/2)* 1.5
	{
		vspeed += 0.2
	} else {vspeed += 0.8}
}
if y >= (room_height - screenMarginY) && vspeed >= -maxspeedY
{
	if vspeed <= (maxspeedY/2)* 1.5
	{
		vspeed -= 0.2
	} else {vspeed -= 0.8}
}