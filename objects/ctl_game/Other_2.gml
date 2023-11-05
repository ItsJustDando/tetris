global.game_over = false;
global.game_speed = (60*0.25);
global.current_game_speed = global.game_speed;
global.game_speed_faster = (60*0.15);

global.collided_left = false;
global.collided_down = false;
global.collided_right = false;

global.left_pressed = false;
global.right_pressed = false;
global.up_pressed = false;

global.score = 0;
global.high_score = 0;
global.level = 0;

global.ini_score_names = [];
global.ini_score_count = [];

ini_open("tetris_save");

var _add_name = "";
var _add_score = "";
var _num = 0;

global.high_score = ini_read_real("score", "highscore", 0);

do {
	_add_name = ini_read_string("names", "save" + string(_num), "nothing");
	array_insert(global.ini_score_names, 0, _add_name);	
	_num += 1;
} until _add_name = "nothing";

array_delete(global.ini_score_names, 0, 1);

_num = 0;

do {
	_add_score = ini_read_real("score", "save" + string(_num), -1);
	array_insert(global.ini_score_count, 0, _add_score);	
	_num += 1;
} until _add_score = -1;

array_delete(global.ini_score_names, 0, 1);

ini_close();