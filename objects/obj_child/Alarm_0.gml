// Speeds up as carousel starts moving

// Chooses randomly between 2 options to make the speeds approach their cap
// Elige al azar 2 opciones para que las velocidades se acerquen a sus maximos
if choose(true, false)
{
	// Hspeed += 1/2, vspeed += 1/4
	if abs(hspeed) < maxspeedX
	{
		hspeed = clamp(hspeed + (dirHolder * 0.5), -maxspeedX, maxspeedX);
	}
	if abs(vspeed) < maxspeedY
	{
		vspeed = clamp(vspeed + (dirHolderY * 0.25), -maxspeedY, maxspeedY);
	}
} else
{
	// Hspeed += 1/4, vspeed += 1/2
	if abs(hspeed) < maxspeedX
	{
		hspeed = clamp(hspeed + (dirHolder * 0.25), -maxspeedX, maxspeedX);
	}
	if abs(vspeed) < maxspeedY
	{
		vspeed = clamp(vspeed + (dirHolderY * 0.5), -maxspeedY, maxspeedY);
	}
}

// Keep repeating the alarm until both speeds reach their max
if (abs(hspeed) < maxspeedX || abs(vspeed) < maxspeedY)
{
	alarm[0] = game_get_speed(gamespeed_fps) * 10;
}