// Inherit the parent event
event_inherited();

characterEnemy = false;
pointsValue = 5;

image_xscale = 1.5;
image_yscale = 1.5;


// Starting movement direction. 50% chance of left or right
// Direccion inicial. 50% de probabilidad de ser izquierda o derecha
startdir = round(random_range(0, 1));
// Starting speed, will increase later
hspeed = 2;
// -1 if moving left, 1 if moving right | -1 si va izquierda, 1 si va derecha
dirHolder = 1;
if startdir == 0 {hspeed *= -1; dirHolder = -1}
// Starting Y direction | Direccion Y inicial
dirHolderY = -1;
//vspeed = 8
riseTimer = game_get_speed(gamespeed_fps) * 2;

// Distance from the screen border to start changing direction
// Distancia del borde para iniciar cambio de direccion
screenMarginX = 200;
screenMarginY = 150;
maxspeedX = 6;
maxspeedY = 7;

alarm[0] = game_get_speed(gamespeed_fps) * 1;