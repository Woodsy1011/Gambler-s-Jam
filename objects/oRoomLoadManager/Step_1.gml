//!!!!!!!!!!!!!!! DO NOT EDIT ANYTHING UNLESS YOU KNOW WHAT YOU ARE DOING !!!!!!!!!!!!!!!!!

if (room == UpgradeRoom) {
	instance_destroy();
	exit;
}

if (!pre_generated) {
	pre_generated = true;
		
	tile_size = 32;
	r_width = 30;	//size of a mini room
	r_height = 17;
	
	room_count_x = ceil(room_width / r_width / tile_size);	//how many rooms to save along the y
	room_count_y = ceil(room_height / r_width / tile_size);	//how many rooms to save along the y
	room_positions = [];
	
	room_grid_w = 9;	//how many rooms to create along each axis
	room_grid_h = 7;	//(only really used in the step section)
	
	x_margin = 2;	//space from top left of main room to first mini room
	y_margin = 2;
	x_buffer = 4;	//space between mini rooms
	y_buffer = 4;
	
	rooms_c2h = [];	//combat, 2 doors horizontal
	rooms_c2v = [];	//combat, 2 doors vertical
	rooms_c2a = []; //combat, 2 doors anywhere
	rooms_c3a = []; //combat, 3 doors anywhere
	rooms_s = [];	//spawn, 1 door at top
	rooms_g = [];	//spawn, 4 doors
	rooms_e = [];	//spawn, 1 door at bottom
	
	room_enemy_grid = [];
	enemies_in_room = 0;
	door_update_delay = 60;
	door_update_timer = 0;
	target_door_open = false;
	global.doorsOpen = false;
	
	//main tileset
	var _lay_id = layer_get_id("LevelTileset");
	var _map_id = layer_tilemap_get_id(_lay_id);
	var _blank = tilemap_get(_map_id, 0, 0);
	
	//room type tags
	_lay_id = layer_get_id("RoomTags");
	var _tag_map_id = layer_tilemap_get_id(_lay_id);
	
	//room type tag presets
	_lay_id = layer_get_id("Tags_DoNotTouch");
	var _dne_map_id = layer_tilemap_get_id(_lay_id);
	var _tag_types = {
		tile_c2h : tilemap_get(_dne_map_id, 1, 0),
		tile_c2v : tilemap_get(_dne_map_id, 2, 0),
		tile_c2a : tilemap_get(_dne_map_id, 3, 0),
		tile_c3a : tilemap_get(_dne_map_id, 4, 0),
		tile_s : tilemap_get(_dne_map_id, 0, 1),
		tile_g : tilemap_get(_dne_map_id, 1, 1),
		tile_e : tilemap_get(_dne_map_id, 2, 1),
	}
	
	var _start_x, _start_y;	//first coords of each mini room
	var _room_data;
	
	//for collision checking against all actual enemy spawners
	mask_index = sEnemySpawner;
	image_xscale = r_width;
	image_yscale = r_height;
	var _enemy_spawners = ds_list_create();
	
	//iterate through each pre-made room
	for (var i = 0; i < room_count_x; i++) {
		_start_x = x_margin + (r_width + x_buffer) * i; 
		
		for (var j = 0; j < room_count_y; j++) {
			_start_y = y_margin + (r_height + y_buffer) * j;
			
			//only save if there is actually a room there
			if (tilemap_get(_map_id, _start_x, _start_y) != _blank) {
				
				//iterate through each tile in the mini room
				_room_data = {
					_tiles : [],
					_spawners : [],
				};
				
				for (var k = 0; k < r_width; k++) {
					for (var l = 0; l < r_height; l++) {
						_room_data._tiles[k][l] = tilemap_get(_map_id, _start_x + k, _start_y + l);
					}
				}
				
				
				//find enemy spawners in this room
				instance_place_list(_start_x * tile_size, _start_y * tile_size, oEnemySpawner, _enemy_spawners, false);
				var _all_spawner_data = [];
				var _inst, _spawner_data;
				
				if (ds_list_size(_enemy_spawners) >= 1) {
					for (var k = 0; k < ds_list_size(_enemy_spawners); k++) {
						_inst = _enemy_spawners[| k];
						_inst._x = _inst.x - _start_x * tile_size;
						_inst._y = _inst.y - _start_y * tile_size;
						_spawner_data = {
							_x : _inst._x,
							_y : _inst._y,
							_eg1 : _inst.enemyGroup1,
							_ea1 : _inst.enemyAmount1,
							_eg2 : _inst.enemyGroup2,
							_ea2 : _inst.enemyAmount2,
							_eg3 : _inst.enemyGroup3,
							_ea3 : _inst.enemyAmount3,
							_radius : _inst.spawnRadius,
						}
						
						array_push(_all_spawner_data, _spawner_data);
					}
				} else {
					_all_spawner_data = -1;
				}
				
				_room_data._spawners = _all_spawner_data;
				ds_list_clear(_enemy_spawners);
				
				
				//store room data in associated room array
				//probably not optimal way to do this but it works
				switch tilemap_get(_tag_map_id, _start_x - 1, _start_y - 1)
				{
					case _tag_types.tile_c2h:
						array_push(rooms_c2h, _room_data);
					break;
					case _tag_types.tile_c2v:
						array_push(rooms_c2v, _room_data);
					break;
					case _tag_types.tile_c2a:
						array_push(rooms_c2a, _room_data);
					break;
					case _tag_types.tile_c3a:
						array_push(rooms_c3a, _room_data);
					break;
					case _tag_types.tile_s:
						array_push(rooms_s, _room_data);
					break;
					case _tag_types.tile_g:
						array_push(rooms_g, _room_data);
					break;
					case _tag_types.tile_e:
						array_push(rooms_e, _room_data);
					break;
				}
				
				
				
			}
		}
	}
	
	
	
	
	
	//-----Collect door feature data for later-----
	#region --- door directions ---
	door_data = [];
	var _data = [];
	_lay_id = layer_get_id("LevelFeatures_DoNotTouch");
	_map_id = layer_tilemap_get_id(_lay_id);
	
	//door going up
	for (var i = 0; i < 6; i++) {
		for (var j = 0; j < 3; j++) {
			_data[i][j] = tilemap_get(_map_id, i, j);
		} 
	}
	door_data[0] = _data;
	_data = [];
	
	//door going down
	for (var i = 7; i < 13; i++) {
		for (var j = 0; j < 2; j++) {
			_data[i - 7][j] = tilemap_get(_map_id, i, j);
		} 
	}
	door_data[1] = _data;
	_data = [];
	
	//door going left
	for (var i = 0; i < 2; i++) {
		for (var j = 4; j < 9; j++) {
			_data[i][j - 4] = tilemap_get(_map_id, i, j);
		} 
	}
	door_data[2] = _data;
	_data = [];
	
	//door going right
	for (var i = 3; i < 5; i++) {
		for (var j = 4; j < 9; j++) {
			_data[i - 3][j - 4] = tilemap_get(_map_id, i, j);
		} 
	}
	door_data[3] = _data;
	#endregion
	
	
	
	//for creating doorways once level generation has mostly concluded
	function create_doorway(_dir, _x, _y) {
		var _lay_id = layer_get_id("LevelTileset");
		var _map_id = layer_tilemap_get_id(_lay_id);
		var _tile_data, _door_h, _door_w;
		
		switch (_dir) {
			case "up":
				_door_w = 6;
				_door_h = 3;
				for (var k = 0; k < _door_w; k++) {
					for (var l = 0; l < _door_h; l++) {
						_tile_data = door_data[0][k][l];
						tilemap_set(_map_id, _tile_data, _x + k - (_door_w / 2), _y + l);
					}
				}
				instance_create_layer(_x * tile_size, _y * tile_size + 86, "Doors", oDoorwayHorizontal);
			break;
			case "down":
				_door_w = 6;
				_door_h = 2;
				for (var k = 0; k < _door_w; k++) {
					for (var l = 0; l < _door_h; l++) {
						_tile_data = door_data[1][k][l];
						tilemap_set(_map_id, _tile_data, _x + k - (_door_w / 2), _y + l);
					}
				}
				instance_create_layer(_x * tile_size, _y * tile_size + 56, "Doors", oDoorwayHorizontal);
			break;
			case "left":
				_door_w = 2;
				_door_h = 5;
				for (var k = 0; k < _door_w; k++) {
					for (var l = 0; l < _door_h; l++) {
						_tile_data = door_data[2][k][l];
						tilemap_set(_map_id, _tile_data, _x + k, _y + l - floor(_door_h / 2));
					}
				}
				instance_create_layer(_x * tile_size + 47, _y * tile_size + 48, "Doors", oDoorwayVertical);
			break;
		
			case "right":
				_door_w = 2;
				_door_h = 5;
				for (var k = 0; k < _door_w; k++) {
					for (var l = 0; l < _door_h; l++) {
						_tile_data = door_data[3][k][l];
						tilemap_set(_map_id, _tile_data, _x + k, _y + l - floor(_door_h / 2));
					}
				}
				instance_create_layer(_x * tile_size + 17, _y * tile_size + 48, "Doors", oDoorwayVertical);
			break;
		}
	}
	
	
	loaded = false;
	x_buffer = 2;	//make it smaller so there's less space between rooms
	y_buffer = 2;
	room_goto(Level);
}