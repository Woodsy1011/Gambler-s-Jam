if (!loaded) {
	loaded = true;
	show_debug_message("Generating level layout");
	var _start_time = current_time;
	randomise();
	
	room_grid_w = 9;
	room_grid_h = 7;
	room_grid = ds_grid_create(room_grid_w, room_grid_h);
	ds_grid_clear(room_grid, -1);
	
	
	//-----Level layout generation-----
	
	//spawn room
	room_grid[# 4, 4] = "spawn";
	
	//first room from spawn room
	var _x = 4;
	var _y = 4
	var _dir_options, _backup_dir, _target_x, _target_y;	//not used yet
	var _dir = choose(0, 90, 180);	//right, up or left
	_x += lengthdir_x(1, _dir);
	_y += lengthdir_y(1, _dir);
	room_grid[# _x, _y] = "combat";
	
	//second room from spawn room
	for (var i = 0; i < 5; i++) {
		//pick a direction
		_backup_dir = _dir;
		array_filter_value = (_dir + 180) mod 360;
		_dir_options = [0, 90, 180, 270];
		_dir_options = array_shuffle(array_filter(_dir_options, remove_value));
		_dir = _dir_options[0];
		_x += lengthdir_x(1, _dir);
		_y += lengthdir_y(1, _dir);
		
		//set room type if room is not already set
		if (room_grid[# _x, _y] == -1 && point_in_rectangle(_x, _y, 0, 0, room_grid_w - 1, room_grid_h - 1)) {
			room_grid[# _x, _y] = "combat";
		} else {
			_dir = _backup_dir
			_x -= lengthdir_x(1, _dir);
			_y -= lengthdir_y(1, _dir);
			i--;
		}
	}
	
	
	
	
	//-----Level room sorting-----
	//loop through each "room" room, figure out how many neighbours, then assign it the proper room type from there
	for (var i = 0; i < room_grid_w; i++) {
		for (var j = 0; j < room_grid_h; j++) {
			switch room_grid[# i, j] { 
				case "spawn":
					room_grid[# i, j] = rooms_c3a[0];
				break;
				case "combat":
					room_grid[# i, j] = rooms_c2h[0];
				break;
			}
		}
	}
	
	
	
	//-----Level tile population-----
	
	var _lay_id = layer_get_id("LevelTileset");
	var _map_id = layer_tilemap_get_id(_lay_id);
	
	var _start_x, _start_y;	//first coords of each mini room
	var _tile_data;
	//iterate through each pre-made room
	for (var i = 0; i < room_grid_w; i++) {
		_start_x = x_margin + (r_width + x_buffer) * i; 
		
		for (var j = 0; j < room_grid_h; j++) {
			_start_y = y_margin + (r_height + y_buffer) * j;
			
			if (room_grid[# i, j] != -1) {
				//iterate through each tile in the mini room
				for (var k = 0; k < r_width; k++) {
					for (var l = 0; l < r_height; l++) {
						_tile_data = room_grid[# i, j];
						tilemap_set(_map_id, _tile_data[k][l], _start_x + k, _start_y + l)
					}
				}
			}
		}
	}
	
	show_debug_message(string("Level loaded. Time taken: {0}ms", current_time - _start_time));
}

if (keyboard_check(vk_space)) {
	loaded = false;
	room_restart();
}