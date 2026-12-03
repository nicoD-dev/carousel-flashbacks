// ---------- Reusable spawner up-down code ------------------

// Moves the balloon up and down, whenever it reaches a 20 pixel difference from it's starting position
if (x < xstart - 20) hspeed += 0.1;
if (x > xstart + 20) hspeed -= 0.1;