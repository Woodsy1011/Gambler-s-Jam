///@desc spawn important stuff
instance_create_layer(0, 0, "Managers", oCameraManager);
instance_create_layer(0, 0, "Managers", oGUIManager);
instance_create_layer(0, 0, "Managers", oHitstopManager);

runJacobCode = false

cell_size = 32;
map_width = ceil(960 / cell_size);
map_height = ceil(540 / cell_size);
path_map = ds_grid_create(map_width, map_height);

enum path_dirs {
	u = 90,
	ur = 45,
	r = 0,
	dr = 315,
	d = 270,
	dl = 225,
	l = 180,
	ul = 135
}