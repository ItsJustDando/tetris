if instance_place(x, bbox_bottom, obj_immovableCell) {
	pnt_cell.changeCellType = true;
}

if global.left_pressed == true {
	global.left_pressed = false;
	if global.collided_left == true {
		global.collided_left = false;
		exit;
	} else {
		x -= 32;
	}
}

if global.right_pressed == true {
	global.right_pressed = false;
	if global.collided_right == true {
		global.collided_right = false;
		exit;
	} else {
			x += 32;
	}
}

if global.up_pressed == true {
	global.up_pressed = false;
	if global.collided_down == true or global.collided_left == true or global.collided_right == true {
		global.collided_down = false;
		global.collided_right = false;
		global.collided_left = false;
		exit;
	} else {
			current_rotation += 1;
	}
}

if current_rotation > 3 {
	current_rotation = 0;
}