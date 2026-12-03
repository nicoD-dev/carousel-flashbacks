// This object manages the creation of spawners for progressive difficulty

alarm[0] = game_get_speed(gamespeed_fps) * 10;
alarm[1] = game_get_speed(gamespeed_fps) * 30;
butterflycreated = false;
alarm[2] = game_get_speed(gamespeed_fps) * 120;

obj_music_manager.alarm[0] = 1;