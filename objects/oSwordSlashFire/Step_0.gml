if (instance_exists(oPlayer)) {
	//destroy at end of attack
	if (sword.attack_timer <= 0) {
		instance_destroy();
	}
	
	x = oPlayer.x;
	y = oPlayer.y;
	
	image_xscale = -sword.target_side * oPlayer.artefacts.fireRange.fireRange[oPlayer.artefacts.fireRange.tier - 1] * oPlayer.sword_range_mult;
	image_yscale = oPlayer.artefacts.fireRange.fireRange[oPlayer.artefacts.fireRange.tier - 1] * oPlayer.sword_range_mult


	for (var i = 3; i < 5 * oPlayer.artefacts.fireRange.fireRange[oPlayer.artefacts.fireRange.tier - 1];i++)
	{
		var dir = sword.image_angle + 90
		var distance = 20 * i
		var spawn_x = x + lengthdir_x(distance, dir);
		var spawn_y = y + lengthdir_y(distance, dir);
		fire_particles(spawn_x, spawn_y)
	}
	
} else {
	instance_destroy();
}