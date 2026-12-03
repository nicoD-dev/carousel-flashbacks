

if room == EndRoom
{
	if variable_global_exists("final_score")
	{points = global.final_score}
if instance_exists(obj_PlayerPointer)
{
	points = global.final_score;
}

if count_points < points
{
	count_points = lerp(count_points, points, 0.02);
	
	// jumps to the last number so it doesn't get stuck forever
	if points - count_points < 1
	{
		count_points = points
	}
}

}