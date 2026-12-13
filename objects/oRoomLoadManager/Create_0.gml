if (!variable_global_exists("level")) {
	global.level = 1;
} else {
	global.level += 0.5;	//look idk why this works please just trust me
}

pre_generated = false;
perform_extra_code = true;
//loaded = true;
//perform_extra_code = false;
//target_door_open = true;