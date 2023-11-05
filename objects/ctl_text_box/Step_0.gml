if(keyboard_check(vk_anykey) and string_length(text)) < 200 and string_length(text) < 6 {
	text = text+string(keyboard_string);
	keyboard_string = "";
}

if(keyboard_check(vk_backspace) and !keyboard_check_pressed(vk_backspace) and delete_timer == 4){
	text = string_delete(text,string_length(text), 1);
	delete_timer = 0;
	keyboard_string = "";
}

if keyboard_check_pressed(vk_enter) {
	show_debug_message("ADDING TO INI")
	ini_open("tetris_save");
	
	var _num_names = array_length(global.ini_score_names);
	
	ini_write_real("score", "highscore", global.high_score);
	ini_write_string("names", "save" + string(_num_names), text);
	ini_write_real("score", "save" + string(_num_names), global.score);
	
	ini_close();
	game_end()
}

if(delete_timer != 4){
	delete_timer ++;
}