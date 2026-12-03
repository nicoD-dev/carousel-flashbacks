// ---------- Reusable spawner up-down code ------------------

// Moves the balloon up and down, whenever it reaches a 20 pixel difference from it's starting position
if (y < ystart - 20) vspeed += 0.1;
if (y > ystart + 20) vspeed -= 0.1;

if x > room_width + 60 {instance_destroy()}