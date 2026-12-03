
if room == EndRoom
{
draw_self();

draw_set_font(Font1);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_black);

// Find the exact center of the screen
var _center_x = display_get_gui_width()  / 2;
var _center_y = display_get_gui_height()  / 2;


// Draw the header
draw_text_transformed(_center_x, _center_y - 40, "YOUR SCORE:", 2, 2, 0);

// Draw the rapidly counting score below it (round() prevents decimals)

draw_text_transformed(_center_x, _center_y + 20, string(round(count_points)), 3, 3, 0);

// Reset alignment so it doesn't accidentally affect other draw events
draw_set_halign(fa_left);
draw_set_valign(fa_top);
}
draw_set_color(c_white);

