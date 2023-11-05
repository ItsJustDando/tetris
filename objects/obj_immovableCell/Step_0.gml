if check_collision(0, -1, pnt_cell) and ctl_game.checkDestroy == global.game_speed {
	with pnt_cell {
		obj_immovableCell.my_shape_sprite = my_shape_sprite;
		instance_change(obj_immovableCell, true);
	}
}