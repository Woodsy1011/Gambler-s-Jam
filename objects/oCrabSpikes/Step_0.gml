if global.pause = false
{
	if check_tile_collision(x + x_vel, y) || check_door_collision(x + x_vel, y)
	{
		instance_destroy()
	}
	if check_tile_collision(x, y + y_vel) || check_door_collision(x, y + y_vel)
	{
		instance_destroy()
	}
	x += x_vel
	y += y_vel
	
	if place_meeting(x, y, oSwordSlash)
	{
		if instance_exists(oPlayer)
		{
			if oPlayer.artefacts.deflectBullets.enabled = true
			{
				trigger_hitstop(8);
				camera_shake(4, 10, 0.4)
				var spikeSpeed = spike_speed * oPlayer.artefacts.deflectBullets.bulletSpeed[oPlayer.artefacts.deflectBullets.tier - 1];
				var bullet = instance_create_layer(x,y,"Player",oPlayerBullet)
				var bulletDir = dir + 180
				bullet.x_vel = lengthdir_x(spikeSpeed, bulletDir);
				bullet.y_vel = lengthdir_y(spikeSpeed, bulletDir);
				bullet.sprite_index = sCrabSpike
				bullet.mask_index = sPlayerBullet
				instance_destroy();
			} else if (!played_sound) {
				played_sound = true;
				trigger_hitstop(4);
				camera_shake(4, 10, 0.4)
				audio_play_sound(WallBlock, 0, false);
			}
		}
	}
}