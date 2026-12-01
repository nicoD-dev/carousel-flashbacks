
if reverse = true{
	path_start(Path_up_down, 3, path_action_reverse, false);
	path_position = 0;
} else
{
	path_start(Path_up_down, -3, path_action_reverse, false);
	path_position = 1;
}
alarm[0] = game_get_speed(gamespeed_fps) * random_range(2, 7);