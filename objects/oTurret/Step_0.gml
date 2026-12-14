if global.pause == false && global.hitstop == false && oRoomLoadManager.door_update_timer <= 0
{
	enemyDamage()
	//-----Invulnerability-----
	#region
	if (invulnerableTimer > 0)
	{
		invulnerableTimer -= 1;
	}
	
	//When timer is zero make player vulnerable again
	invulnerable = invulnerableTimer > 0;
	#endregion
	
	
	if instance_exists(oPlayer)
	{	
		var hit = line_check_tile_collision(x, y, oPlayer.x, oPlayer.y)
		
		//fire at player if line of sight
		if hit == false
		{
			animationStop = false
			image_speed = 1
			image_angle = point_direction(x,y,oPlayer.x,oPlayer.y)
		}
		else
		{
			animationStop = true
		}
		
		if image_index = 2
		{
			var bullet = instance_create_depth(x,y,0,oEnemyBullet)
				
			var dir = point_direction(x, y, oPlayer.x, oPlayer.y);
				
			bullet.direction = point_direction(x,y,oPlayer.x,oPlayer.y)
			bullet.image_angle = bullet.direction
			bullet.bulletSpeed = bulletSpeed
			bullet.dir = dir
			}
		
	}
}
else
{
	enemyDamage()
	image_speed = 0
}