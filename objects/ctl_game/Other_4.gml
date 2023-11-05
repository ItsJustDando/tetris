if room == rm_gameOver {
	show_debug_message("CREATED TEXT BOX");
	instance_create_layer((room_width/2)-49, room_height-(room_height/3)-32, layer, ctl_text_box);
}