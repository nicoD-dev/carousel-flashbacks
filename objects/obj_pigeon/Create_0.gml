pointsValue = -30;
characterEnemy = true;

// Sets initial sprite and animation speed
sprite_index = spr_pigeon_appear;
image_speed = 2;


image_xscale = 2;
image_yscale = 2;


// Current pigeon action: flydown, idle, rise, fly
pigeonState = "flydown";

// Sets a timer to move to the pidgeon target object
targetMove = game_get_speed(gamespeed_fps) *  random_range(3, 7);


// Variables for initial flydown state
landingX = x + 100;
landingY = y + 50;

// Variables to set the starting position during rise state
startX = x;
startY = y;

