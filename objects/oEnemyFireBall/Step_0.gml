if global.pause = false
{

if place_meeting(x,y,oPlayer) && !destroy && chasePlayer
{
	destroy = true
	alarm_set(2,1)
}

if chasePlayer = true
{
	x += fire_x_vel
	y += fire_y_vel
	
	//explode if hit a wall or door
	if check_tile_collision(x, y) || check_door_collision(x, y)
	{
		instance_create_layer(x,y,"Enemies", oExplosion, {
			image_xscale : explosionSize,
			image_yscale : explosionSize,
		});
		
		instance_destroy();
	}
	
	//destroy/explode/deflect if hit by sword
	if place_meeting(x, y, oSwordSlash)
	{
		if instance_exists(oPlayer)
		{
			if oPlayer.artefacts.deflectBullets.enabled = false
			{
				instance_create_layer(x,y,"Enemies", oExplosion, {
					image_xscale : explosionSize,
					image_yscale : explosionSize,
					canDamagePlayer : false	//don't damage the player cos they parried it
				});
				instance_destroy();
				trigger_hitstop(8);
				camera_shake(4, 10, 0.4)
			}
			else
			{
				trigger_hitstop(8);
				camera_shake(4, 10, 0.4)
				var bulletSpeed = fireSpeed * oPlayer.artefacts.deflectBullets.bulletSpeed[oPlayer.artefacts.deflectBullets.tier - 1];
				var bullet = instance_create_layer(x,y,"Player",oPlayerBullet)
				var bulletDir = dir + 180
				bullet.x_vel = lengthdir_x(bulletSpeed, bulletDir);
				bullet.y_vel = lengthdir_y(bulletSpeed, bulletDir);
				bullet.sprite_index = sEnemyFireBall
				bullet.mask_index = sPlayerBullet
				instance_destroy();
			}
		}
	}
}
else
{
	if instance_exists(creator)
	{
		x = creator.x + (16 * cos((creator.fireBallTimer + position_offset)*angleSpeed))
		y = creator.y + (16 * sin((creator.fireBallTimer + position_offset)*angleSpeed))
	}
	else
	{
		instance_destroy()
	}
}
}

draw_light_radial(c_orange, x - 3, y - 3, 5);