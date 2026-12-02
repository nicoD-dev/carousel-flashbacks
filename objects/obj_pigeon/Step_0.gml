// Switch statemnt checks current state and ejecutes the corresponding code each frame
switch (pigeonState)
{
	case "flydown":
		move_towards_point(landingX, landingY, 1.5);
		if (point_distance(x, y, landingX, landingY) <= 2)
		{
			
			pigeonState = "idle"
		}
		
	break;
	case "idle":
	hspeed = 0;
	vspeed = 0;
		if targetMove > 0
		{
			targetMove--;
			if targetMove <= 0 {alarm[0] = game_get_speed(gamespeed_fps) * 0.1}
		}
		startY = y
		startX = x
	break;
	case "rise":
	if y > startY - 20
	{
		vspeed = max(vspeed - 0.15, -3);
		hspeed = max(hspeed - 0.05, -1);
	} else {vspeed = 0; hspeed = 0; }
	break;
	case "fly":
		direction = point_direction(x, y, obj_pigeon_target.x, obj_pigeon_target.y)
		sprite_index = spr_pigeon_fly;
		
	break;

}
if place_meeting(x,y, obj_pigeon_target) {instance_destroy()}

