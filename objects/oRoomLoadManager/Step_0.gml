//all the procedural generation stuff
if (!loaded) {
	persistent = false;
	loaded = true;
	show_debug_message("Generating level layout");
	var _start_time = current_time;
	randomise();
	
	
	room_grid = ds_grid_create(room_grid_w, room_grid_h);		//holds room type e.g. "combat"
	room_data_grid = ds_grid_create(room_grid_w, room_grid_h);	//holds room tile data
	room_player_grid = ds_grid_create(room_grid_w, room_grid_h);//holds data about the player in the room e.g. "undiscovered", "in_combat", "cleared"
	ds_grid_clear(room_grid, -1);
	ds_grid_clear(room_data_grid, -1);
	ds_grid_clear(room_player_grid, -1);
	
	
	//-----Level layout generation-----
	
	//spawn room
	room_grid[# 4, 5] = "spawn";
	room_grid[# 4, 4] = "gamble";	//everything goes out from here
	var _dir_options = [0, 90, 180]; //right, up or left
	var _exit_room_i = 0;	//create exit room on first trail - can be pushed back if not enough space
	var _health_room_i = 1;
	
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
		
		
		if (global.level < 5) {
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
					if (i == _exit_room_i && j == _trail_length - 2) {
						room_grid[# _x, _y] = "exit";
					} else if (i == _health_room_i && j == _trail_length - 2) {
						room_grid[# _x, _y] = "health";
					} else {
						room_grid[# _x, _y] = "combat";
					}
				}
				
				_dir = _prev_dir;
				array_delete(_change_dir, 0, 1);
			}
			
		} else {
			room_grid[# 4, 3] = "boss";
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
					room_data_grid[# i, j] = rooms_c[irandom(array_length(rooms_c) - 1)];
				break;
				case "health":
					room_data_grid[# i, j] = rooms_h[0];
				break;
				case "boss":
					show_debug_message("########################")
					room_data_grid[# i, j] = rooms_b[0];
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
	var _spawn_data, _sx, _sy;
	
	//iterate through each pre-made room
	for (var i = 0; i < room_grid_w; i++) {
		_start_x = x_margin + (r_width + x_buffer) * i; 
		
		for (var j = 0; j < room_grid_h; j++) {
			_start_y = y_margin + (r_height + y_buffer) * j;
			
			if (typeof(room_data_grid[# i, j]) == "struct" && room_data_grid[# i, j]._tiles != -1) {
				//mark as undiscovered
				room_player_grid[# i, j] = "undiscovered";
				
				//iterate through each tile in the mini room
				for (var k = 0; k < r_width; k++) {
					for (var l = 0; l < r_height; l++) {
						_tile_data = room_data_grid[# i, j]._tiles;
						tilemap_set(_map_id, _tile_data[k][l], _start_x + k, _start_y + l)
					}
				}
				
				//bonus features e.g. doors and objects
				switch (room_grid[# i, j]) {
					//-----SPAWN-----
					case "spawn":
						create_doorway("up", _start_x + (r_width / 2), _start_y - 1);
						
						if (!instance_exists(oPlayer)) {
							instance_create_layer((_start_x + r_width / 2) * tile_size, (_start_y + r_height / 2) * tile_size + 150, "Player", oPlayer);
						} else {
							oPlayer.x = (_start_x + r_width / 2) * tile_size;
							oPlayer.y = (_start_y + r_height / 2) * tile_size + 150;
						}
						instance_create_layer(0, 0, "Managers", oLevelManager);
					break;
				
				
					//-----GAMBLE-----
					case "gamble":
						create_doorway("up", _start_x + (r_width / 2), _start_y - 1);
						create_doorway("down", _start_x + (r_width / 2), _start_y + r_height - 1);
						if (global.level < 5) {
							create_doorway("left", _start_x - 1, _start_y + (r_height / 2));
							create_doorway("right", _start_x + r_width - 1, _start_y + (r_height / 2));
						}
						
						instance_create_layer((_start_x + r_width / 2) * tile_size, (_start_y + r_height / 2) * tile_size, "Player", oSlotMachine);
						instance_create_layer((_start_x + r_width / 2) * tile_size - 80, (_start_y + r_height / 2) * tile_size - 96, "Managers", oShop, {
							image_xscale : 5,
							image_yscale : 4,
						});
					break;
				
				
					//-----BOSS CRAB-----
					case "boss":
						create_doorway("down", _start_x + (r_width / 2), _start_y + r_height - 1);
					break;
				
				
					//-----COMBAT-----
					case "combat":
						//door to the left if there is a room there
						if (typeof(room_data_grid[# i - 1, j]) == "struct" && room_data_grid[# i - 1, j]._tiles != -1) {
							create_doorway("left", _start_x - 1, _start_y + (r_height / 2));
						}
						//door to the right if there is a room there
						if (typeof(room_data_grid[# i + 1, j]) == "struct" && room_data_grid[# i + 1, j]._tiles != -1) {
							create_doorway("right", _start_x + r_width - 1, _start_y + (r_height / 2));
						}
						//door down if there is a room there
						if (typeof(room_data_grid[# i, j + 1]) == "struct" && room_data_grid[# i, j + 1]._tiles != -1) {
							create_doorway("down", _start_x + (r_width / 2), _start_y + r_height - 1);
						}
						//door up if there is a room there
						if (typeof(room_data_grid[# i, j - 1]) == "struct" && room_data_grid[# i, j - 1]._tiles != -1) {
							create_doorway("up", _start_x + (r_width / 2), _start_y - 1);
						}
					break;
					
					
					//-----HEALTH-----
					case "health":
						var _gap = 50;
						instance_create_layer((_start_x + r_width / 2) * tile_size, (_start_y + r_height / 2) * tile_size, "Player", oHealthCapsule);
						instance_create_layer((_start_x + r_width / 2) * tile_size, (_start_y + r_height / 2) * tile_size + _gap, "Player", oHealthCapsule);
						instance_create_layer((_start_x + r_width / 2) * tile_size, (_start_y + r_height / 2) * tile_size - _gap, "Player", oHealthCapsule);
						instance_create_layer((_start_x + r_width / 2) * tile_size + _gap, (_start_y + r_height / 2) * tile_size, "Player", oHealthCapsule);
						instance_create_layer((_start_x + r_width / 2) * tile_size + _gap, (_start_y + r_height / 2) * tile_size + _gap, "Player", oHealthCapsule);
						instance_create_layer((_start_x + r_width / 2) * tile_size + _gap, (_start_y + r_height / 2) * tile_size - _gap, "Player", oHealthCapsule);
						instance_create_layer((_start_x + r_width / 2) * tile_size - _gap, (_start_y + r_height / 2) * tile_size, "Player", oHealthCapsule);
						instance_create_layer((_start_x + r_width / 2) * tile_size - _gap, (_start_y + r_height / 2) * tile_size + _gap, "Player", oHealthCapsule);
						instance_create_layer((_start_x + r_width / 2) * tile_size - _gap, (_start_y + r_height / 2) * tile_size - _gap, "Player", oHealthCapsule);
						
						//door to the left if there is a room there
						if (typeof(room_data_grid[# i - 1, j]) == "struct" && room_data_grid[# i - 1, j]._tiles != -1) {
							create_doorway("left", _start_x - 1, _start_y + (r_height / 2));
						}
						//door to the right if there is a room there
						if (typeof(room_data_grid[# i + 1, j]) == "struct" && room_data_grid[# i + 1, j]._tiles != -1) {
							create_doorway("right", _start_x + r_width - 1, _start_y + (r_height / 2));
						}
						//door down if there is a room there
						if (typeof(room_data_grid[# i, j + 1]) == "struct" && room_data_grid[# i, j + 1]._tiles != -1) {
							create_doorway("down", _start_x + (r_width / 2), _start_y + r_height - 1);
						}
						//door up if there is a room there
						if (typeof(room_data_grid[# i, j - 1]) == "struct" && room_data_grid[# i, j - 1]._tiles != -1) {
							create_doorway("up", _start_x + (r_width / 2), _start_y - 1);
						}
					break;
				
				
					//-----EXIT-----
					case "exit":
						//door to the left if there is a room there
						if (typeof(room_data_grid[# i - 1, j]) == "struct" && room_data_grid[# i - 1, j]._tiles != -1) {
							create_doorway("left", _start_x - 1, _start_y + (r_height / 2));
						}
						//door to the right if there is a room there
						if (typeof(room_data_grid[# i + 1, j]) == "struct" && room_data_grid[# i + 1, j]._tiles != -1) {
							create_doorway("right", _start_x + r_width - 1, _start_y + (r_height / 2));
						}
						//door down if there is a room there
						if (typeof(room_data_grid[# i, j + 1]) == "struct" && room_data_grid[# i, j + 1]._tiles != -1) {
							create_doorway("down", _start_x + (r_width / 2), _start_y + r_height - 1);
						}
						
						
						//door to the top, always
						//raw code cos we don't want an oDoorway object
						_door_w = 6;
						_door_h = 3;
						for (var k = 0; k < _door_w; k++) {
							for (var l = 0; l < _door_h; l++) {
								_tile_data = door_data[0][k][l];
								tilemap_set(_map_id, _tile_data, _start_x + (r_width / 2) + k - (_door_w / 2), _start_y - 1 + l);
							}
						}
						
						instance_create_layer((_start_x + r_width / 2) * tile_size - 64, _start_y * tile_size - 32, "Managers", oDoorExit, {
							image_xscale : 4,
							image_yscale : 3,
						});
						
						instance_create_layer((_start_x + r_width / 2) * tile_size, (_start_y + r_height / 2) * tile_size, "Managers", oFountainStructure);
						instance_create_layer((_start_x + r_width / 2) * tile_size - 64, (_start_y + r_height / 2) * tile_size - 80, "Managers", oFountain, {
							image_xscale : 4,
							image_yscale : 3,
						});
					break;
				}
				
				//move all enemy spawners to their proper positions in the room
				if (room_data_grid[# i, j]._spawners != -1) {
					for (var k = 0; k < array_length(room_data_grid[# i, j]._spawners); k++) {
						_spawn_data = room_data_grid[# i, j]._spawners[k];
						_sx = _spawn_data._x + _start_x * tile_size;
						_sy = _spawn_data._y + _start_y * tile_size;
						room_enemy_grid[i][j][k] = instance_create_layer(_sx, _sy, "EnemySpawners", oEnemySpawner, {
							enemyGroup1 : _spawn_data._eg1,
							enemyAmount1 : _spawn_data._ea1,
							enemyGroup2 : _spawn_data._eg2,
							enemyAmount2 : _spawn_data._ea2,
							enemyGroup3 : _spawn_data._eg3,
							enemyAmount3 : _spawn_data._ea3,
							spawnRadius : _spawn_data._radius
						});
					}
				}
			}
            
          room_positions[i][j][0] = (_start_x + r_width / 2) * tile_size;
          room_positions[i][j][1] = (_start_y + r_height / 2) * tile_size;
		}
	}
	
	show_debug_message(string("Level loaded. Time taken: {0}ms", current_time - _start_time));
}



if (perform_extra_code) {
	//figure out which mini room the player is in
	if (instance_exists(oPlayer)) {
	    var _player_dist = 1000000;
	    var _x, _y, _pdist;
	    for (var i = 0; i < array_length(room_positions); i++) {
	        for (var j = 0; j < array_length(room_positions[i]); j++) {
	            _x = room_positions[i][j][0];
	            _y = room_positions[i][j][1];
	            _pdist = point_distance(_x, _y, oPlayer.x, oPlayer.y);
	            
	            if (_pdist < _player_dist) {
	                _player_dist = _pdist;
	                player_room_coords = [i, j];
	            }
	        }
	    }
		
		_x = player_room_coords[0];
		_y = player_room_coords[1];
		
		door_update_timer--;
		if (door_update_timer <= 0) {
			global.doorsOpen = target_door_open;
		}
		
		if (!global.doorsOpen && !target_door_open && enemies_in_room <= 0) {
			target_door_open = true;
			door_update_timer = door_update_delay;
		}
		
		
		//trigger enemy spawners if player is in the same room
		if (room_player_grid[# _x, _y] == "undiscovered") {
			room_player_grid[# _x, _y] = "in_combat";
			
			//don't put walls back up if gamble or exit room
			if (room_grid[# _x, _y] != "gamble" && room_grid[# _x, _y] != "exit") {
				target_door_open = false;
				door_update_timer = door_update_delay;
			}
			
			var _start_x = x_margin + (r_width + x_buffer) * _x;
			var _start_y = y_margin + (r_height + y_buffer) * _y;
			oEnemyGrid.create_enemy_grid(_start_x * tile_size, _start_y * tile_size, r_width, r_height);
			
			if (array_length(room_enemy_grid) >= _x + 1) {
				if (array_length(room_enemy_grid[_x]) >= _y + 1) {
					var _enemy_list = room_enemy_grid[_x][_y];
					
					if (array_length(_enemy_list) > 0) {
						for (var i = 0; i < array_length(_enemy_list); i++) {
							_enemy_list[i].trigger_spawn = true;
						}
					}
				}
			}
		}
	}
	
	
	//reset
	
	if (keyboard_check(vk_space)) {
		loaded = false;
		audio_stop_sound(sndCrank_Up_That_Menu)
		audio_stop_sound(sndCrank_Up_That_Menu_Loop)
		audio_stop_sound(sndRampage_Eleven)
		audio_stop_sound(sndRampage_Eleven_Loop)
		
		room_restart();
	}
}