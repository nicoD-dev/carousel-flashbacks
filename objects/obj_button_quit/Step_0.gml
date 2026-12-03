if (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter)) {
			// executes left mouse click event
            event_perform(ev_mouse, ev_left_press);
}