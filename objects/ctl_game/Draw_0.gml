switch room {
	case rm_game:
		draw_set_color(C_DARK_LIME);
		
		for (var _lineWidthCount = 0; _lineWidthCount < 11; _lineWidthCount += 1) {
			draw_line_width(CELL_WIDTH*_lineWidthCount-1, 0, CELL_WIDTH*_lineWidthCount-1, room_height, 2);
		}
		
		for (var _lineHeightCount = 0; _lineHeightCount < 17; _lineHeightCount += 1) {
			draw_line_width(0, CELL_HEIGHT*_lineHeightCount-1, GAME_WIDTH, CELL_HEIGHT*_lineHeightCount-1, 2);
		}
		
		draw_set_font(fnt_small);
		draw_set_halign(fa_center);
		
		draw_text_outline(432, 23, "NEXT PEICE", C_BLACK2, C_LIME, 2);
		
		//draw_cell_shape("Z", 432, 80);
		draw_cell_shape(global.next_shape, 432, 80, global.next_shape_sprite);
		
		draw_text_outline(432, 221, "SCORE", C_BLACK2, C_LIME, 2);
		
		draw_set_font(fnt_big);
		draw_set_halign(fa_left);
		
		draw_text(360, 162, "LEVEL " + string(global.level));
		
		draw_text(360, 241, string(global.score));
		draw_text(360, 276, "HI " + string(global.high_score));
		
		var _num_names = array_length(global.ini_score_names);
		for (var i = 0; i < _num_names; i++) {
			if i > 5 {
				break;
			}
			draw_text(360, 311+(35*i), global.ini_score_names[i] + " " + string(global.ini_score_count[i]));
		}
	break;

	case rm_gameOver:
		draw_set_font(fnt_huge);
		draw_set_halign(fa_center);
		
		draw_text_outline(room_width/2, room_height/4, "GAME OVER", C_BLACK2, C_LIME2, 4);
		
		draw_set_font(fnt_small);
		draw_text_outline(room_width/2, (room_height-(room_height/2.5))-32, "Type in your name:", C_LIME, C_LIME2, 0);
		
		draw_text_outline(room_width/2, (room_height-(room_height/2.5))-128, "SCORE " + string(global.score), C_LIME, C_LIME2, 0);
		
		if global.score > global.high_score {
			draw_text_outline(room_width/2, (room_height-(room_height/2.5))-96, "YOU BEAT THE HIGH SCORE!", C_LIME, C_LIME2, 0);
		} else {
			draw_text_outline(room_width/2, (room_height-(room_height/2.5))-96, "HI " + string(global.high_score), C_LIME, C_LIME2, 0);
		}
		
		draw_text_outline(room_width/2, (room_height-(room_height/2.5))-64, "LEVEL " + string(global.level), C_LIME, C_LIME2, 0)
	break;
}