
// Necesario para prevenir crash
if (instance_exists(obj_title_screen_manager)) {
    
    // Check if this button is selected
    if (obj_title_screen_manager.selected == button_id) {
        image_index = 1;
        
        // Listen for Z or Enter every frame
        if (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter)) {
			// executes left mouse click event
            event_perform(ev_mouse, ev_left_press);
        }
    } else {
        image_index = 0;
    }
    
}
