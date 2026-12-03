// Initial values

// Randomizes seed so that no two sessions are the same | Randomiza seed para que no sean iguales las partidas
randomise();

// Test code to launch game on dev's desired monitor. Must comment out for full release !!!!!
//window_set_position(-1200, 00)


// Camera cooldown variable | Variable de cooldown de camara
CameraCooldown = 0;

// Maximum and remaining uses of the camera | Usos maximos y restantes de la camara
CamMaxUse = 50;
CamUseLeft = 50;

//speed, horizontal speed and vertical speed
spd = 5;
hspd = 0;
vspd = 0;


// Scales player object up
image_xscale = 2;
image_yscale = 2;

// Score
points = 0;
x2multTimer = 0;
global.final_score = 0;


// Calls the list of spawner children once when starting the game
global.spawnable_point_objs = object_get_children(obj_points_parent, obj_child);
