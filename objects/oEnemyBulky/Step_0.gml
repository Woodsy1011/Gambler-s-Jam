if global.pause == false && global.hitstop == false
{
	image_speed = 1
	checkForPlayer()
	enemyDamage()
	knockbackMovement()
	enemyAttack()
	
	//-----Attack-----
	#region
	if attackActive = true and attackStart = false
	{
		attackStart = true
		var hammer = instance_create_depth(x,y,0,oEnemyBulkyHammer)
		var dir = point_direction(x, y, oPlayer.x, oPlayer.y);
		hammer.image_angle = dir - 180
		hammer.deleteAngle = dir + 180
		hammer.creator = id
		alarm_set(2,40)
	}
	#endregion
	
	
	//-----Invulnerability-----
	#region
	if (invulnerableTimer > 0)
	{
		invulnerableTimer -= 1;
	}
	
	//When timer is zero make player vulnerable again
	invulnerable = invulnerableTimer > 0;
	#endregion


	//-----Invulnerability-----
	#region
	if (invulnerableTimer > 0)
	{
		invulnerableTimer -= 1;
	}

	//When timer is zero make player vulnerable again
	invulnerable = invulnerableTimer > 0;
	#endregion


	//-----Face-----
	#region
	if instance_exists(oPlayer) {
		image_xscale = sign(oPlayer.x - x);
	}
	if alert = false
	{
		sprite_index = sBulkyIdle
	}
	else
	{
		sprite_index = sBulkyRun
	}
	if knockback_time > 0
	{
		sprite_index = sBulkyIdle
	}
	#endregion
}
else
{
	path_end()
	image_speed = 0
}