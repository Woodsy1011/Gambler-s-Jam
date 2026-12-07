if (!loaded) {
	loaded = true;
	show_debug_message("Generating level layout");
	
	room_grid =[[-1, -1, 0, -1, -1],
				[-1, -1, 1, -1, -1],
				[1, 0, 0, 1, 0]];
	
	var lay_id = layer_get_id("Tileset");
	var map_id = layer_tilemap_get_id(lay_id);
	
	var _start_x, _start_y;	//first coords of each mini room
	
	//iterate through each pre-made room
	for (var i = 0; i < array_length(room_grid[0]); i++) {
		_start_x = x_margin + (r_width + x_buffer) * i; 
		
		for (var j = 0; j < array_length(room_grid); j++) {
			_start_y = y_margin + (r_height + y_buffer) * j;
			
			if (room_grid[j][i] != -1) {
				//iterate through each tile in the mini room
				for (var k = 0; k < r_width; k++) {
					for (var l = 0; l < r_height; l++) {
						tilemap_set(map_id, rooms[room_grid[j][i]][k][l], _start_x + k, _start_y + l);
					}
				}
			}
		}
	}
}