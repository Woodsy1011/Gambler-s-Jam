if (!loaded) {
	loaded = true;
	show_debug_message("Generating level layout");
	var _start_time = current_time;
	randomise();
	
	room_grid_w = 9;
	room_grid_h = 7;
	room_grid = ds_grid_create(room_grid_w, room_grid_h);		//holds room type e.g. "combat"
	room_data_grid = ds_grid_create(room_grid_w, room_grid_h);	//holds room tile data
	ds_grid_clear(room_grid, -1);
	ds_grid_clear(room_data_grid, -1);
	
	
	//-----Level layout generation-----
	
	//spawn room
	room_grid[# 4, 5] = "spawn";
	room_grid[# 4, 4] = "gamble";	//everything goes out from here
	var _dir_options = [0, 90, 180]; //right, up or left
	var _exit_room_i = 0;	//create exit room on first trail - can be pushed back if not enough space
	
	for (var i = 0; i < 3; i++) {
		
		//set up first room and this trail's direction
		var _x = 4;
		var _y = 4;
		var _trail_length = 3;
		
		//pick a direction and make it inacessible for other trails
		var _random = irandom_range(0, array_length(_dir_options) - 1);
		var _dir = _dir_options[_random];
		array_delete(_dir_options, _random, 1);
		var _prev_dir = _dir;
		
		//array holds a value in a random place to offset the next room
		var _change_dir = array_create(_trail_length - 1);
		_change_dir[0] = 1;
		_change_dir = array_shuffle(_change_dir);
		
		_x += lengthdir_x(1, _dir);
		_y += lengthdir_y(1, _dir);
		room_grid[# _x, _y] = "combat";
		
		
		//next rooms from spawn room
		for (var j = 0; j < _trail_length - 1; j++) {
			//pick a direction
			if (_change_dir[0] == 1) {
				_prev_dir = _dir;
				_dir += 90 * choose(1, -1);
			}
			
			_x += lengthdir_x(1, _dir);
			_y += lengthdir_y(1, _dir);
			
			//push back exit room spawning till i find a trail that doesn't have a room above it
			if (i == _exit_room_i && j == _trail_length - 2 && room_grid[# _x, _y - 1] != -1) {
				_exit_room_i++;
			}
			
			//set room type if room is not already set
			if (room_grid[# _x, _y] == -1 && point_in_rectangle(_x, _y, 0, 0, room_grid_w - 1, room_grid_h - 1)) {
				//final room of first trail
				if (i == _exit_room_i && j == _trail_length - 2){
					room_grid[# _x, _y] = "exit";
				} else {
					room_grid[# _x, _y] = "combat";
				}
			}
			
			_dir = _prev_dir;
			array_delete(_change_dir, 0, 1);
		}
	}
	
	
	
	//-----Level room sorting-----
	//loop through each "room" room, figure out how many neighbours, then assign it the proper room type from there
	for (var i = 0; i < room_grid_w; i++) {
		for (var j = 0; j < room_grid_h; j++) {
			switch room_grid[# i, j] { 
				case "spawn":
					room_data_grid[# i, j] = rooms_s[0];
				break;
				case "gamble":
					room_data_grid[# i, j] = rooms_g[0];
				break;
				case "exit":
					room_data_grid[# i, j] = rooms_e[0];
				break;
				case "combat":
					room_data_grid[# i, j] = rooms_c2h[0];
				break;
			}
		}
	}
	
	
	//-----Level tile population-----
	
	var _lay_id = layer_get_id("LevelTileset");
	var _map_id = layer_tilemap_get_id(_lay_id);
	
	var _start_x, _start_y;	//first coords of each mini room
	var _tile_data;
	var _door_w, _door_h;
	
	//iterate through each pre-made room
	for (var i = 0; i < room_grid_w; i++) {
		_start_x = x_margin + (r_width + x_buffer) * i; 
		
		for (var j = 0; j < room_grid_h; j++) {
			_start_y = y_margin + (r_height + y_buffer) * j;
			
			if (room_data_grid[# i, j] != -1) {
				//iterate through each tile in the mini room
				for (var k = 0; k < r_width; k++) {
					for (var l = 0; l < r_height; l++) {
						_tile_data = room_data_grid[# i, j];
						tilemap_set(_map_id, _tile_data[k][l], _start_x + k, _start_y + l)
					}
				}
				
				//bonus features e.g. doors and objects
				switch (room_grid[# i, j]) {
					case "spawn":
						create_doorway("up", _start_x + (r_width / 2), _start_y - 1);
						
						instance_create_layer(_start_x * tile_size + 200, _start_y * tile_size + 200, "Player", oPlayer);
						instance_create_layer(0, 0, "Managers", oLevelManager);
					break;
					case "gamble":
						create_doorway("up", _start_x + (r_width / 2), _start_y - 1);
						create_doorway("down", _start_x + (r_width / 2), _start_y + r_height - 1);
						create_doorway("left", _start_x - 1, _start_y + (r_height / 2));
						create_doorway("right", _start_x + r_width - 1, _start_y + (r_height / 2));
					break;
					case "combat":
						create_doorway("left", _start_x - 1, _start_y + (r_height / 2));
						create_doorway("right", _start_x + r_width - 1, _start_y + (r_height / 2));
					break;
				}
			
				if (room_grid[# i, j] == rooms_s[0]) {
					
				}
			}
            
          room_cam_positions[i][j][0] = _start_x * tile_size;
          room_cam_positions[i][j][1] = _start_y * tile_size;
		}
	}
	
	show_debug_message(string("Level loaded. Time taken: {0}ms", current_time - _start_time));
}


//reset
/*
if (keyboard_check(vk_space)) {
	loaded = false;
	audio_stop_sound(sndCrank_Up_That_Menu)
	audio_stop_sound(sndCrank_Up_That_Menu_Loop)
	audio_stop_sound(sndRampage_Eleven)
	audio_stop_sound(sndRampage_Eleven_Loop)
	
	room_restart();
}