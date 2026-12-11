if (instance_exists(oPlayer)) {
	//destroy at end of attack
	if (sword.attack_timer <= 0) {
		instance_destroy();
	}
	
	x = oPlayer.x;
	y = oPlayer.y;
	
	image_xscale = -sword.target_side * oPlayer.sword_range_mult;
	image_yscale = 1 * oPlayer.sword_range_mult;
} else {
	instance_destroy();
}