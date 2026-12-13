global.mp_grid = 0;
tile_size = 16;

// Get the tilemap ID 
var _level_map = layer_tilemap_get_id(layer_get_id("LevelTileset"));
var _types_map = layer_tilemap_get_id(layer_get_id("TypesTileset_DoNotTouch"));
 
// Loop through every cell and mark solid tiles as blocked

//check to see if collides with certain blocks
if (!variable_global_exists("ignore_tiles")) {
    global.ignore_tiles = [];
    for (var i = 0; i < 8; i++) {
        for (var j = 0; j < 2; j++) {
            array_push(global.ignore_tiles, tilemap_get(_types_map, i, j));
        }
    }
}


function create_enemy_grid(_x, _y, _w, _h) {
	_w *= 2;
	_h *= 2;
	
	//Create motion planning grid
	mp_grid_clear_all(global.mp_grid);
	
	global.mp_grid = mp_grid_create(_x, _y, _w, _h, tile_size, tile_size);
	
	//Add solid instances to grid
	mp_grid_add_instances(global.mp_grid, oWall, false);
	mp_grid_add_instances(global.mp_grid, oSpike, false);
	mp_grid_add_instances(global.mp_grid, pDoorway, false);
	
	// Get the tilemap ID 
	var _level_map = layer_tilemap_get_id(layer_get_id("LevelTileset"));
	var _tile_data, _allowed;
	
	// Loop through every cell and mark solid tiles as blocked
	for (var i = _x / 32; i < _x / 32 + _w; i++) {
	    for (var j = _y / 32; j < _y / 32 + _h; j++) {
	        _tile_data = tilemap_get(_level_map, i, j);
	        _allowed = false;
			
	        for (var k = 0; k < array_length(global.ignore_tiles); k++) {
	            if (_tile_data == global.ignore_tiles[k]) {
	                _allowed = true;
	            }
	        }
	        
			//hacky but it works
	        if (!_allowed) {
	            mp_grid_add_cell(global.mp_grid, i * 2 - _x / 16, j * 2 - _y / 16);
	            mp_grid_add_cell(global.mp_grid, i * 2 - _x / 16 + 1, j * 2 - _y / 16);
	            mp_grid_add_cell(global.mp_grid, i * 2 - _x / 16, j * 2 - _y / 16 + 1);
	            mp_grid_add_cell(global.mp_grid, i * 2 - _x / 16 + 1, j * 2 - _y / 16 + 1);
	        }
	    }
	}
}