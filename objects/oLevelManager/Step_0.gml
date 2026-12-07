
if (instance_exists(oPlayer)) {
	ds_grid_clear(path_map, "blank")
	
	var _cx = round(oPlayer.x / cell_size);
	var _cy = round(oPlayer.y / cell_size);
	
	//player position
	path_map[# _cx, _cy] = "target";
	
	//neighbouring cells (trust this is easier)
	path_map[# _cx, _cy - 1] = path_dirs.d;
	path_map[# _cx + 1, _cy] = path_dirs.l;
	path_map[# _cx, _cy + 1] = path_dirs.u;
	path_map[# _cx - 1, _cy] = path_dirs.r;
	
	//put in all neighbours of neighbours
	var _cells_to_sort = [	[_cx, _cy - 2],		//1 above player cell
							[_cx + 1, _cy - 1],	//1 right 1 up
							[_cx + 2, _cy],		//2 right
							[_cx + 1, _cy + 1],	//1 below
							[_cx, _cy + 2],		//1 above player cell
							[_cx - 1, _cy + 1],	//1 right 1 up
							[_cx - 2, _cy],		//2 right
							[_cx - 1, _cy - 1]];//1 below
	
	var _neighbours, _neighbour_dirs, _sum;
	var _c = 0;
	
	//loop through every grid in the scene
	//only does 40 for now for performance reasons
	while (_c < 40) {
		_c++;
		show_debug_message(array_length(_cells_to_sort))
		
		_cx = _cells_to_sort[0][0];
		_cy = _cells_to_sort[0][1];
		
		_neighbours = [	[_cx, _cy - 1],	//1 above player cell
						[_cx + 1, _cy],	//1 right
						[_cx, _cy + 1],	//1 below
						[_cx - 1, _cy]];//1 left
		
		_neighbour_dirs = [];
		
		//loop through the 4 neighbours to collect their directions
		for (var i = 0; i < array_length(_neighbours); i++) {
			if (_neighbours[i][0] >= 0 && _neighbours[i][0] < map_width && _neighbours[i][1] >= 0 && _neighbours[i][1] < map_height) {
				if (path_map[# _neighbours[i][0], _neighbours[i][1]] != "blank") {
					array_push(_neighbour_dirs, path_map[# _neighbours[i][0], _neighbours[i][1]]);
				} else {
					array_push(_cells_to_sort, _neighbours[i]);
				}
			}
		}
		
		//change value based on those directions
		if (array_length(_neighbour_dirs) == 1) {
			path_map[# _cx, _cy] = _neighbour_dirs[0];
		} else {
			array_sort(_neighbour_dirs, true);
			_sum = 0;
			
			for (var i = 0; i < array_length(_neighbour_dirs); i++) {
				//make sure everything is between -180 and 180 if theres too big a difference
				if (_neighbour_dirs[array_length(_neighbour_dirs) - 1] - _neighbour_dirs[0] > 180 && _neighbour_dirs[i] > 180) {
					_neighbour_dirs[i] -= 360;
				}
				
				_sum += _neighbour_dirs[i];
			}
			path_map[# _cx, _cy] = _sum / array_length(_neighbour_dirs);
		}
		
		path_map[# _cx, _cy] = path_dirs.ul;
		
		array_delete(_cells_to_sort, 0, 1);
	}
}