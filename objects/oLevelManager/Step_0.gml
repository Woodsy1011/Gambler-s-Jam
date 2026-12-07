if global.pause = false
{
if (grid == undefined)
{
	var _c = 16;	//cell size
	grid = mp_grid_create(0 ,0 ,room_width/_c ,room_height/_c, _c, _c);
}

mp_grid_add_instances(grid, pWall, false)
mp_grid_add_instances(grid, oSpike, false)
}