// ---------- Reusable spawner up-down code ------------------
if y <= screenMarginY && vspeed <= 6
{
	if vspeed >= -(6/2)* 1.5
	{
		vspeed += 0.2
	} else {vspeed += 0.8}
}
if y >= (room_height - screenMarginY) && vspeed >= -6
{
	if vspeed <= (6/2)* 1.5
	{
		vspeed -= 0.2
	} else {vspeed -= 0.8}
}
