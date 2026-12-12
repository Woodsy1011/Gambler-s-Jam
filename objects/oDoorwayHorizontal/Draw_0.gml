//only draw and more importantly create surfaces if the player is nearby
if (instance_exists(oPlayer) && abs(point_distance(x, y, oPlayer.x, oPlayer.y)) < 1500) {
	//bottom frame of the door
	draw_self();
	
	//draw the door that opens and closes to a surface so it looks like it slots into the frame
	if (door_surf == -1 || !surface_exists(door_surf)) {
		door_surf = surface_create(sprite_width, sprite_height - 9);
	}
	
	var _surf_w = surface_get_width(door_surf);
	var _surf_h = surface_get_height(door_surf);
	
	surface_set_target(door_surf);
	draw_clear_alpha(c_black, 0);
	
	draw_sprite(sDoorwayHorizontal, 1, _surf_w / 2, sprite_height + door_y);
	
	surface_reset_target();
	draw_surface(door_surf, x - _surf_w / 2, y - _surf_h - 9);
}