// Keyboard up and down
if keyboard_check_pressed(vk_down) || keyboard_check_pressed(vk_up)
{
	selected = 1- selected;
}

// Mouse check when hovering over the button
var _mouseX = device_mouse_x_to_gui(0);
var _mouseY = device_mouse_y_to_gui(0);
var _hover = false;

/*
for (var i = 0; i < 2; i++)
{
	var 
}