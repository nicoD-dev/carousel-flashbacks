// Defines off screen limits
var _left = -offset;
var _top = -offset;
var _right = room_width + offset;
var _down = room_height + offset;

switch (side)
{
	case 0:
		x += spd;
		if x >= _right{x= _right; side = 1}
	break;
	case 1:
		y += spd;
		if y >= _down {y= _down; side = 2}
	break;
	case 2:
		x -= spd;
		if x <= _left {x = _left; side = 3}
	break;
	case 3:
		y -= spd;
		if y <= _top {y = _top; side = 0}
	break;
}