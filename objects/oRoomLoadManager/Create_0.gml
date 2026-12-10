//!!!!!!!!!!!!!!! DO NOT EDIT ANYTHING UNLESS YOU KNOW WHAT YOU ARE DOING !!!!!!!!!!!!!!!!!
tile_size = 32;
r_width = 30;	//size of a mini room
r_height = 17;

room_count_x = ceil(room_width / r_width / tile_size);	//how many rooms you want to save along the y
room_count_y = ceil(room_height / r_width / tile_size);	//how many rooms you want to save along the y
room_cam_positions = [];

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

//iterate through each pre-made room
for (var i = 0; i < room_count_x; i++) {
	_start_x = x_margin + (r_width + x_buffer) * i; 
	
	for (var j = 0; j < room_count_y; j++) {
		_start_y = y_margin + (r_height + y_buffer) * j;
		
		//only save if there is actually a room there
		if (tilemap_get(_map_id, _start_x, _start_y) != _blank) {
			
			//iterate through each tile in the mini room
			_room_data = [];
			for (var k = 0; k < r_width; k++) {
				for (var l = 0; l < r_height; l++) {
					_room_data[k][l] = tilemap_get(_map_id, _start_x + k, _start_y + l);
				}
			}
			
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

show_debug_message(room_cam_positions)

loaded = false;
room_goto(Level);

array_filter_value = -1;
function remove_value(_array, _index) {
	return _array != array_filter_value;
}