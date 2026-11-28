/// @DnDAction : YoYo Games.Drawing.Set_Color
/// @DnDVersion : 1
/// @DnDHash : 4FA9F73C
/// @DnDArgument : "color" "$FF000000"
draw_set_colour($FF000000 & $ffffff);
var l4FA9F73C_0=($FF000000 >> 24);
draw_set_alpha(l4FA9F73C_0 / $ff);

/// @DnDAction : YoYo Games.Drawing.Draw_Value
/// @DnDVersion : 1
/// @DnDHash : 52E6DE9D
/// @DnDArgument : "x" "10"
/// @DnDArgument : "y" "10"
/// @DnDArgument : "caption" ""Points: ""
/// @DnDArgument : "var" "obj_PlayerPointer.points"
draw_text(10, 10, string("Points: ") + string(obj_PlayerPointer.points));