/// @DnDAction : YoYo Games.Drawing.Set_Font
/// @DnDVersion : 1
/// @DnDHash : 3CC8F94D
/// @DnDArgument : "font" "Font1"
/// @DnDSaveInfo : "font" "Font1"
draw_set_font(Font1);

/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 687B002B
/// @DnDArgument : "code" "/// @description Execute Code$(13_10)display_set_gui_size(800, 450);"
/// @description Execute Code
display_set_gui_size(800, 450);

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

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 00A53AFC
/// @DnDArgument : "var" "obj_PlayerPointer.x2multTimer"
/// @DnDArgument : "op" "2"
if(obj_PlayerPointer.x2multTimer > 0){	/// @DnDAction : YoYo Games.Drawing.Draw_Value
	/// @DnDVersion : 1
	/// @DnDHash : 69917CD9
	/// @DnDParent : 00A53AFC
	/// @DnDArgument : "x" "300"
	/// @DnDArgument : "y" "20"
	/// @DnDArgument : "caption" ""2x multiplier time remaining: ""
	/// @DnDArgument : "var" "round((obj_PlayerPointer.x2multTimer) /game_get_speed(gamespeed_fps))"
	draw_text(300, 20, string("2x multiplier time remaining: ") + string(round((obj_PlayerPointer.x2multTimer) /game_get_speed(gamespeed_fps))));}