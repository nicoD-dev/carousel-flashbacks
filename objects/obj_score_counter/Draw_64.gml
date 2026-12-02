/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 687B002B
/// @DnDArgument : "code" "/// @description Execute Code$(13_10)display_set_gui_size(900, 500);"
/// @description Execute Code
display_set_gui_size(900, 500);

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

/// @DnDAction : YoYo Games.Drawing.Draw_Value
/// @DnDVersion : 1
/// @DnDHash : 681D490D
/// @DnDArgument : "x" "10"
/// @DnDArgument : "y" "25"
/// @DnDArgument : "caption" ""Remaining photos: ""
/// @DnDArgument : "var" "obj_PlayerPointer.CamUseLeft"
draw_text(10, 25, string("Remaining photos: ") + string(obj_PlayerPointer.CamUseLeft));

/// @DnDAction : YoYo Games.Drawing.Draw_Value
/// @DnDVersion : 1
/// @DnDHash : 695D8A8D
/// @DnDArgument : "x" "10"
/// @DnDArgument : "y" "40"
/// @DnDArgument : "caption" ""Camera cooldown: ""
/// @DnDArgument : "var" "obj_PlayerPointer.CameraCooldown"
draw_text(10, 40, string("Camera cooldown: ") + string(obj_PlayerPointer.CameraCooldown));