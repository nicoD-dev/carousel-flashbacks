draw_self();

draw_set_font(Font1);
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_text_transformed(x + 0, y - 18, string(button_text), 1.5, 1.5, 0);

draw_set_halign(fa_left);
draw_set_valign(fa_top);