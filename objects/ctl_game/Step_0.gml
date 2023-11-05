if global.lines_cleared >= 10 {
	global.lines_cleared -= 10;
	global.level += 1;
	global.game_speed = global.game_speed*0.05
}

if !instance_exists(pnt_cell) && checkDestroy == 0 && room != rm_gameOver {
	
	var _random_shape = global.next_shape;
	var _random_shape_sprite = global.next_shape_sprite;
	global.next_shape = choose("T", "I", "o", "L", "J", "Z", "S");
	
	switch global.next_shape {
		case "T":
			global.next_shape_sprite = 0;
		break;
		
		case "I":
			global.next_shape_sprite = 6;
		break;
		
		case "o":
			global.next_shape_sprite = 1;
		break;
		
		case "L":
			global.next_shape_sprite = 4;
		break;
		
		case "J":
			global.next_shape_sprite = 3;
		break;
		
		case "S":
			global.next_shape_sprite = 2;
		break;
		
		case "Z":
			global.next_shape_sprite = 5;
		break;
	}
	
	for (var i = 0; i < 3; i += 1) {
		var _shapeBox = instance_create_layer(CELL_WIDTH*4-16, CELL_HEIGHT/2, "Shape_layer", obj_cell, {
			my_shape_type : _random_shape,
			my_shape_place : i,
			my_shape_sprite : _random_shape_sprite
		})
	}

	var _parentShapeBox = instance_create_layer(CELL_WIDTH*4-16, CELL_HEIGHT+16, "Shape_layer", obj_controllerCell, {
		my_shape_type : _random_shape,
		my_shape_sprite : _random_shape_sprite
		})
	
	//text for game over
	var _game_over_collision_list = ds_list_create();
	if collision_line_list(16, 16, GAME_WIDTH-16, 16, obj_immovableCell, false, true, _game_over_collision_list, false) > 0 {
		global.game_over = true;
	}
}

checkDestroy += 1

if global.game_over {
	global.game_over = false;
	room_goto(rm_gameOver);
	if global.score > global.high_score {
		global.high_score = global.score;
	}
}