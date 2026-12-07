//!!! change these when you add a new room!
room_count_x = 4;	//how many rooms you want to save along the y
room_count_y = 2;	//how many rooms you want to save along the y

tile_size = 32;
r_width = 30;	//size of a mini room
r_height = 17;

x_margin = 2;	//space from top left of main room to first mini room
y_margin = 2;
x_buffer = 4;	//space between mini rooms
y_buffer = 4;

rooms = [];

var lay_id = layer_get_id("Tileset");
var map_id = layer_tilemap_get_id(lay_id);
var _blank = tilemap_get(map_id, 0, 0);

var _start_x, _start_y;	//first coords of each mini room
var _room_data;

//iterate through each pre-made room
for (var i = 0; i < room_count_x; i++) {
	_start_x = x_margin + (r_width + x_buffer) * i; 
	
	for (var j = 0; j < room_count_y; j++) {
		_start_y = y_margin + (r_height + y_buffer) * j;
		
		//only save if there is actually a room there
		if (tilemap_get(map_id, _start_x, _start_y) != _blank) {
			
			//iterate through each tile in the mini room
			_room_data = [];
			for (var k = 0; k < r_width; k++) {
				for (var l = 0; l < r_height; l++) {
					_room_data[k][l] = tilemap_get(map_id, _start_x + k, _start_y + l);
				}
			}
			
			array_push(rooms, _room_data);
		}
	}
}

loaded = false;
room_goto(Level);