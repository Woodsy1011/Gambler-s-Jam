if global.pause == false && global.hitstop == false
{
	if oRoomLoadManager.door_update_timer <= 0
	{
	image_speed = 1
	fireBallTimer++
	checkForPlayer()
	enemyDamage()
	knockbackMovement()
	enemyAttack()
	
	//-----Attack-----
	#region
	if attackActive = true
	{
		var hit = line_check_tile_collision(x, y, oPlayer.x, oPlayer.y)

		if hit = false
		{
			releaseFireTimer++
		
			if releaseFireTimer = 40
			{
				with(fireBall_1)
				{
					target_x = oPlayer.x
					target_y = oPlayer.y
					dir = point_direction(x, y, target_x, target_y);
					fire_x_vel = lengthdir_x(fireSpeed, dir);
					fire_y_vel = lengthdir_y(fireSpeed, dir);
					chasePlayer = true
				}
				fireBall_1 = noone
			}
		
			if releaseFireTimer = 80
			{
				with(fireBall_2)
				{
					target_x = oPlayer.x
					target_y = oPlayer.y
					dir = point_direction(x, y, target_x, target_y);
					fire_x_vel = lengthdir_x(fireSpeed, dir);
					fire_y_vel = lengthdir_y(fireSpeed, dir);
					chasePlayer = true
				}
				fireBall_2 = noone
			}
		
			if releaseFireTimer = 120
			{
				with(fireBall_3)
				{
					target_x = oPlayer.x
					target_y = oPlayer.y
					dir = point_direction(x, y, target_x, target_y);
					fire_x_vel = lengthdir_x(fireSpeed, dir);
					fire_y_vel = lengthdir_y(fireSpeed, dir);
					chasePlayer = true
				}
				fireBall_3 = noone
			}
		
			if fireBall_1 = noone and fireBall_2 = noone and fireBall_3 = noone and releaseFireTimer > 150
			{
				fireBallTimer = 0
				releaseFireTimer = 0
			
				fireBall_1 = instance_create_layer(x,y,"Enemies", oEnemyFireBall)
				fireBall_1.creator = id
				fireBall_1.position_offset = 0

				fireBall_2 = instance_create_layer(x,y,"Enemies", oEnemyFireBall)
				fireBall_2.creator = id
				fireBall_2.position_offset = 20

				fireBall_3 = instance_create_layer(x,y,"Enemies", oEnemyFireBall)
				fireBall_3.creator = id
				fireBall_3.position_offset = 40
			}
		}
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
	
	
	//-----Face-----
	#region
	if instance_exists(oPlayer) {
		image_xscale = sign(oPlayer.x - x);
	}
	if alert = false
	{
		sprite_index = sWizardIdle
	}
	else
	{
		sprite_index = sWizardChase
	}
	if knockback_time > 0
	{
		sprite_index = sWizardIdle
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


	//-----Face-----
	#region
	if instance_exists(oPlayer) {
		image_xscale = sign(oPlayer.x - x);
	}
	#endregion
	}
	else
	{
		image_speed = 1
		sprite_index = sWizardIdle
	}
}
else
{
	path_end()
	enemyDamage()
	image_speed = 0
}