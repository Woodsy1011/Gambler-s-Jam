door_y_target = open ? door_open_amt : 0;

if (door_y != door_y_target) {
	if (door_y_target == door_open_amt && door_y < door_y_target) {
		door_y_vel += door_acc;
		door_y += door_y_vel;
		
		if (door_y > door_y_target) {
			door_y = door_y_target;
			door_y_vel = 0;
		}
	}
	
	if (door_y_target == 0 && door_y > door_y_target) {
		door_y_vel -= door_acc;
		door_y += door_y_vel;
		
		if (door_y < door_y_target) {
			door_y = door_y_target;
			door_y_vel = 0;
		}
	}
}

//free surface if too far away from player
if (instance_exists(oPlayer) && abs(point_distance(x, y, oPlayer.x, oPlayer.y)) >= 1500) {
	if (door_surf != -1 && surface_exists(door_surf)) {
		surface_free(door_surf);
	}
}

open = global.doorsOpen

if (keyboard_check(ord("L"))) {
	open = !open;
}