if (instance_exists(oPlayer)) {
	//destroy at end of attack
	if (oPlayer.sword.attack_timer <= 0) {
		instance_destroy();
	}
	
	x = oPlayer.x;
	y = oPlayer.y;
	
	image_angle = point_direction(x, y, mouse_x, mouse_y) - 90;
	image_xscale = -oPlayer.sword.target_side;
} else {
	instance_destroy();
}