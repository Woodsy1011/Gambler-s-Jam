door_y_target = open ? 24 : 0;

if (door_y != door_y_target) {
	if (door_y_target == 24 && door_y < door_y_target) {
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

if (keyboard_check_pressed(ord("L"))) {
	open = !open;
}