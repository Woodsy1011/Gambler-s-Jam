if runJacobCode = true
{
for (var i = 0; i < map_width; i++) {
	for (var j = 0; j < map_height; j++) {
		if (path_map[# i, j] != "target" && path_map[# i, j] != "blank") { 
			draw_sprite_ext(sArrow, 0, i * cell_size + 8, j * cell_size + 8, 1, 1, path_map[# i, j], c_white, 1)
		}
	}
}
}