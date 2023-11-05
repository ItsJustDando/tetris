// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function check_collision(_move_x, _move_y, _obj) 
{
	// This checks for an object collision at the new position, where the instance is going to move
	// We get the new position by adding _move_x and _move_y to the instance's X and Y values
	if (place_meeting(x + _move_x, y + _move_y, _obj))
	{
		// If there was an object collision, return true, and end the function
		return true;
	}
}

function draw_text_outline(_x, _y, _string, _outline_color, _fill_color, _width) {
	draw_set_color(_outline_color);
	draw_text(_x-_width, _y, _string);
	draw_text(_x+_width, _y, _string);
	draw_text(_x, _y-_width, _string);
	draw_text(_x, _y+_width, _string);
	draw_text(_x-_width, _y-_width, _string);
	draw_text(_x+_width, _y-_width, _string);
	draw_text(_x-_width, _y+_width, _string);
	draw_text(_x+_width, _y+_width, _string);
	
	draw_set_color(_fill_color);
	draw_text(_x, _y, _string);
}