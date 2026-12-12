if global.pause == false && global.hitstop == false
{
if (trigger_attack) {
	trigger_attack = false;
	target_side *= -1;
	attack_timer = attack_timer_max;
	slash = instance_create_layer(x, y, "Player", oSwordSlash);
	slash.sword = id;
	if oPlayer.artefacts.fireSword.enabled = true
	{
		slash.sprite_index = sPlayerSwordSlashFire;
		slash.mask_index = sPlayerSwordSlash;
	}
	if oPlayer.artefacts.fireRange.enabled = true
	{
		fireSlash = instance_create_layer(x, y, "Player", oSwordSlashFire);
		fireSlash.image_alpha = 0;
		fireSlash.image_xscale = oPlayer.artefacts.fireRange.fireRange[oPlayer.artefacts.fireRange.tier - 1];
		fireSlash.image_yscale = oPlayer.artefacts.fireRange.fireRange[oPlayer.artefacts.fireRange.tier - 1];
		fireSlash.sword = id;
		slash.sprite_index = sPlayerSwordSlashFire;
		slash.mask_index = sPlayerSwordSlash;
	}
}

if (attack_timer > 0) {
	attack_timer--;
}

if (instance_exists(oPlayer))
{
	if oPlayer.player_state = states.normal
	{
		x = oPlayer.x;
		y = oPlayer.y;
		image_xscale = 1 * oPlayer.sword_range_mult
		image_yscale = 1 * oPlayer.sword_range_mult
	
		if (side != target_side) {
			side += side_swap_speed * sign(target_side);
			if (abs(side) > abs(target_side)) {
				side = target_side;
			}
		}
	
		image_angle = point_direction(x, y, mouse_x, mouse_y) - 90 + (side * side_angle_diff);
		angle_offset = 360 / oPlayer.sword_count * sword_id;
		image_angle += angle_offset;
	}
} 
else
{
	instance_destroy();
}
}