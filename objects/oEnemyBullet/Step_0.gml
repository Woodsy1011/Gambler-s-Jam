if global.pause == false && global.hitstop == false
{
if check_tile_collision(x, y)
{
	instance_destroy();
}

if place_meeting(x, y, oSwordSlash)
{
	if instance_exists(oPlayer)
	{
		if oPlayer.powerDeflectBullets = false
		{
			instance_destroy();
			trigger_hitstop(4);
			camera_shake(4, 10, 0.4)
		}
		else
		{
			trigger_hitstop(4);
			camera_shake(4, 10, 0.4)
			var pbulletSpeed = bulletSpeed
			var bullet = instance_create_layer(x,y,"Player",oPlayerBullet)
			var bulletDir = dir + 180
			bullet.x_vel = lengthdir_x(pbulletSpeed, bulletDir);
			bullet.y_vel = lengthdir_y(pbulletSpeed, bulletDir);
			bullet.sprite_index = sEnemyBullet
			bullet.image_angle = bulletDir
			bullet.mask_index = sPlayerBullet
			instance_destroy();
		}
	}
}

x += lengthdir_x(bulletSpeed, dir);
y += lengthdir_y(bulletSpeed, dir);

}

//draw_light_radial(c_red, x, y - 1, 8);
//draw_light_radial(#7E0303, x, y, 16);