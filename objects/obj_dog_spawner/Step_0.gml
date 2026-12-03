// Changes direction when approaching screen borders
// Cambia direccion al acercarse a los bordes de la pantalla
if x <= screenMarginX && hspeed <= 6
{
	if hspeed >= -(6/2)* 1.5
	{
		hspeed += 0.2
	} else {hspeed += 0.5}
}

if x >= (room_width - screenMarginX/2.7) && hspeed >= -6
{
	if hspeed <= (6/2)* 1.5
	{
		hspeed -= 0.2
	} else {hspeed -= 0.5}
}