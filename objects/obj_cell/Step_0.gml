if !instance_exists(obj_controllerCell) {
	exit
} else {
	make_shape(my_shape_type, obj_controllerCell.current_rotation, my_shape_place);
}