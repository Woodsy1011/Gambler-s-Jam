//precise per-pixel tile collision checking

function check_tile_collision(_x, _y) {
	
	var _level_map = layer_tilemap_get_id(layer_get_id("LevelTileset"));
	var _types_map = layer_tilemap_get_id(layer_get_id("TypesTileset_DoNotTouch"));
	
	//create object to do precise checks with
	if (!instance_exists(oTileCollisionCheck)) {
		instance_create_layer(0, 0, "Managers", oTileCollisionCheck);
	}
	
		var _prev_x = x;
		var _prev_y = y;
		x = _x;
		y = _y;
		
		//calculate positions of each corner (it's world-space, not local, for some reason)
		var _x1 = sprite_xoffset - (sprite_xoffset - bbox_left);
		var _x2 = sprite_xoffset + (bbox_right - sprite_xoffset);
		var _y1 = sprite_yoffset - (sprite_yoffset - bbox_top);
		var _y2 = sprite_yoffset + (bbox_bottom - sprite_yoffset);
		
		var _positions = [[_x1, _y1], [_x1, _y2], [_x2, _y1], [_x2, _y2]];
		var _outcome = false;
		
		//check for collisions at each corner
		for (var i = 0; i < array_length(_positions); i++) {
			if (_outcome == false) {
				var _tile_x = tilemap_get_cell_x_at_pixel(_level_map, _positions[i][0], _positions[i][1]);
				var _tile_y = tilemap_get_cell_y_at_pixel(_level_map, _positions[i][0], _positions[i][1]);
				var _tile_data = tilemap_get(_level_map, _tile_x, _tile_y);
                
				//check to see if collides with certain blocks
                if (!variable_global_exists("ignore_tiles")) {
				    global.ignore_tiles = [];
                    for (var j = 0; j < 8; j++) {
                        for (var k = 0; k < 2; k++) {
                            array_push(global.ignore_tiles, tilemap_get(_types_map, j, k));
                        }
                    }
                }
                
                //if it collides with anything that isn't set to ignore, go back
                var _allowed = false;
                for (var j = 0; j < array_length(global.ignore_tiles); j++) {
                    if (_tile_data == global.ignore_tiles[j]) {
                        _allowed = true;
                    }
                }
                
                if (!_allowed) {
                    x = _prev_x;
                    y = _prev_y;
                    return true; 
                }
			}
		}
		
		x = _prev_x;
		y = _prev_y;
		return false;
}