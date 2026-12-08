if (!loaded) {
	loaded = true;
	show_debug_message("Generating level layout");
	
	room_grid_w = 9;
	room_grid_h = 7;
	room_grid = ds_grid_create(room_grid_w, room_grid_h);
	ds_grid_clear(room_grid, -1);
	room_grid[# 8, 0] = rooms_c2h[0];
	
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
					//	tilemap_set(_map_id, rooms[room_grid[j][i]][k][l], _start_x + k, _start_y + l);
						tilemap_set(_map_id, _tile_data[k][l], _start_x + k, _start_y + l)
					}
				}
			}
		}
	}
}