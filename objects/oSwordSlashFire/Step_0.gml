if (instance_exists(oPlayer)) {
	//destroy at end of attack
	if (oPlayer.sword.attack_timer <= 0) {
		instance_destroy();
	}
	
	x = oPlayer.x;
	y = oPlayer.y;
	
	image_xscale = -oPlayer.sword.target_side * oPlayer.artefacts.fireRange.fireRange[oPlayer.artefacts.fireRange.tier - 1];
} else {
	instance_destroy();
}