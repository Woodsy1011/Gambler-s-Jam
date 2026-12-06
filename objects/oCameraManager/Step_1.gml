///@desc window resizing
//change fullscreen mode
if (keyboard_check_pressed(vk_f12)) {
	fullscreen = !fullscreen;
	
	window_set_fullscreen(fullscreen);
	window_set_size(RES_W, RES_H);
}

//ensure fullscreen (only really needed when this object is made for the first time)
if (fullscreen && !window_get_fullscreen()) {
	window_set_fullscreen(true);
}


//resize camera and display surfaces when window size is changed.
//removes the black bars and allows game to be played at any size
if (window_get_width() != prev_game_width || window_get_height() != prev_game_height) {
	
	//if either value is 0, window has been minimised so do nothing
	if (window_get_width() != 0 && window_get_height() != 0) {
		
		var _divisor = window_get_width() / RES_W;
	
		game_width = window_get_width() / _divisor;
		game_height = window_get_height() / _divisor;
		
		//apply all of that
		camera_set_view_size(camera, game_width / zoom, game_height / zoom);
		surface_resize(application_surface, game_width * RES_SCALE, game_height * RES_SCALE);
		display_set_gui_size(game_width / zoom, game_height / zoom);
	}
}