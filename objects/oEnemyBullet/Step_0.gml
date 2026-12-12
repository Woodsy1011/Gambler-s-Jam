if global.pause == false && global.hitstop == false
{
	if check_tile_collision(x, y) || check_door_collision(x, y)
	{
		instance_destroy();
	}
	
	if place_meeting(x, y, oSwordSlash) && instance_exists(oPlayer)
	{
		//regular destroy
		if !oPlayer.artefacts.deflectBullets.enabled
		{
			instance_destroy();
			trigger_hitstop(4);
			camera_shake(4, 10, 0.4)
		}
		
		//get deflected
		else
		{
			trigger_hitstop(4);
			camera_shake(4, 10, 0.4)
			var _bulletSpeed = bulletSpeed * oPlayer.artefacts.deflectBullets.bulletSpeed[oPlayer.artefacts.deflectBullets.tier - 1];
			var bullet = instance_create_layer(x,y,"Player",oPlayerBullet)
			var bulletDir = dir + 180
			bullet.x_vel = lengthdir_x(_bulletSpeed, bulletDir);
			bullet.y_vel = lengthdir_y(_bulletSpeed, bulletDir);
			bullet.sprite_index = sEnemyBullet
			bullet.image_angle = bulletDir
			bullet.mask_index = sPlayerBullet
			instance_destroy();
		}
	}
	
	x += lengthdir_x(bulletSpeed, dir);
	y += lengthdir_y(bulletSpeed, dir);
}