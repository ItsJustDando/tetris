if keyboard_check_pressed(vk_left) {
	global.left_pressed = true;

	if check_collision(-1, 0, obj_immovableCell) == true {
		global.collided_left = true;
	}
}

if keyboard_check_pressed(vk_right) {
	global.right_pressed = true;
	
	if check_collision(1, 0, obj_immovableCell) == true {
		global.collided_right = true;
	}
}

if keyboard_check_pressed(vk_up) {
	global.up_pressed = true;
	
	if check_collision(-1, -1, obj_immovableCell) == true or 
		check_collision(-1, 1, obj_immovableCell) == true or
		check_collision(1, -1, obj_immovableCell) == true or 
		check_collision(1, 1, obj_immovableCell) == true {
		global.collided_down = true;
	}
}

if movable == false {
	exit
}

drop += 1

if changeCellType == false {
	
	if drop == global.game_speed {
		y += CELL_HEIGHT
		drop = 0
	}
}

