//set  grid  /  tile size
tile_size = 16

//Get tiles in room
var _w = ceil(room_width / tile_size)
var _h = ceil(room_height / tile_size)

//Create motion planning grid
global.mp_grid = mp_grid_create(0, 0, _w, _h, tile_size, tile_size)

//Add solid instances to grid
mp_grid_add_instances(global.mp_grid, oWall, false)
mp_grid_add_instances(global.mp_grid, oSpike, false)
 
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


for (var i = 0; i < _w; i++) {
    for (var j = 0; j < _h; j++) {         
        var _tile_data = tilemap_get(_level_map, i / 2, j / 2);         
        show_debug_message(_tile_data)
        
        var _allowed = false;
        for (var k = 0; k < array_length(global.ignore_tiles); k++) {
            if (_tile_data == global.ignore_tiles[k]) {
                _allowed = true;
            }
        }
        
        if (!_allowed) {
            show_debug_message(string("banned a tile at {0}, {1}", i, j)) 
            mp_grid_add_cell(global.mp_grid, i, j);
        }
    }
}