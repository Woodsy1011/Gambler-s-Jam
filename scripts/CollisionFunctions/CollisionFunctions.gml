//tile collision checking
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
    
    //check for collisions at each corner
    for (var i = 0; i < array_length(_positions); i++) {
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
    
    x = _prev_x;
    y = _prev_y;
    return false;
}


//raycast tile collision checking
function line_check_tile_collision(_x1, _y1, _x2, _y2) {
	
	var _level_map = layer_tilemap_get_id(layer_get_id("LevelTileset"));
	var _types_map = layer_tilemap_get_id(layer_get_id("TypesTileset_DoNotTouch"));
	
	//create object to do precise checks with
	if (!instance_exists(oTileCollisionCheck)) {
		instance_create_layer(0, 0, "Managers", oTileCollisionCheck);
	}
        
    //work out how far to increment each axis 
    var _x_dist = _x2 - _x1;
    var _y_dist = _y2 - _y1;
    var _steps = ceil(max(abs(_x_dist), abs(_y_dist)) / 4);
    var _x_step = _x_dist / _steps;
    var _y_step = _y_dist / _steps;
    
    var _x = _x1;
    var _y = _y1;
    
    for (var i = 0; i < _steps; i++) {
		
        var _tile_x = tilemap_get_cell_x_at_pixel(_level_map, _x, _y);
        var _tile_y = tilemap_get_cell_y_at_pixel(_level_map, _x, _y);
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
            return true; 
        }
        
        _x += _x_step;
        _y += _y_step;
    }
    
    return false;
}


//check door collisions
function check_door_collision(_x, _y) {
	if (!place_meeting(_x, _y, pDoorway) || oRoomLoadManager.target_door_open == true) {
		return false;
	} else if (place_meeting(_x, _y, pDoorway) && oRoomLoadManager.target_door_open == false && oRoomLoadManager.door_update_timer >= 40) {
		return false;
	}
	return true;
}