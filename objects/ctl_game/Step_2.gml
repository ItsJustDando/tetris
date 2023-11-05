if checkDestroy == global.game_speed && room != rm_gameOver {
	var _num_lines_cleared = 0;
	for (var _i = 1; _i <= 16; ++_i) {	
		var _list = ds_list_create();
		var _num = collision_line_list(16, GAME_HEIGHT-((_i*32)-16), GAME_WIDTH-16, GAME_HEIGHT-((_i*32)-16), 
					obj_immovableCell, false, true, _list, false);
		
		if _num > 9 {
			_num_lines_cleared += 1;
		    for (var i = 0; i < _num; ++i;) {	
				instance_destroy(_list[| i]);
			}
		}
		ds_list_destroy(_list);
	}
	
//	show_debug_message("Checking if we need to move things down");
	
	for (var _i = 1; _i <= 16; ++_i) {
		var _list = ds_list_create();
		var _num = collision_line_list(16, GAME_HEIGHT-((_i*32)-16), GAME_WIDTH-16, GAME_HEIGHT-((_i*32)-16), 
				obj_immovableCell, false, true, _list, false);
				
//		show_debug_message("Need to move something? {0}", _num);
				
		if _num == 0 {
			
			ds_list_clear(_list);
			
			for (var i = _i+1; i <= 16; ++i) {
				_num = collision_line_list(16, GAME_HEIGHT-((i*32)-16), GAME_WIDTH-16, GAME_HEIGHT-((i*32)-16), 
						obj_immovableCell, false, true, _list, false);
				
				if _num != 0 {
					// found line i is line number
					show_debug_message("Found non empty line! i={0}", i);
					break;
				}
				ds_list_clear(_list);
			}
			
			// found blocks to move num is number of blocks
			show_debug_message("Need to move something? num={0}", _num);
	
			
			if _num != 0 {
				for (var i = 0; i < _num; ++i) {
					with _list[| i] {
						var newY = GAME_HEIGHT-((_i*32)-16);
						show_debug_message("Moving: y={0} newY={1}", y, newY);
						y = newY;
					}
				}
			}
			
		}		
		
		ds_list_destroy(_list);
	}
	
	if _num_lines_cleared > 0 {
		global.lines_cleared += _num_lines_cleared;
		var _add_line_score = 0;
		switch _num_lines_cleared {
			case 1:
				_add_line_score = 40;
			break;
			
			case 2:
				_add_line_score = 100;
			break;
			
			case 3:
				_add_line_score = 300;
			break;
			
			case 4:
				_add_line_score = 1200;
			break;
		}
		show_debug_message("added {0} points", _add_line_score*(global.level+1));
		global.score += _add_line_score*(global.level+1);
	}
	checkDestroy = 0;
}
