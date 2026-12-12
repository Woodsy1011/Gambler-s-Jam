if global.pause = false
{
	enemyDamage()
	sprint_timer++
	shockwave_timer++
	//-----Invulnerability-----
	#region
	if (invulnerableTimer > 0)
	{
		invulnerableTimer -= 1;
	}

	//When timer is zero make player vulnerable again
	invulnerable = invulnerableTimer > 0;
	#endregion
	
	if attackActive = true and attackStart = false
	{
		randomise();
		attack_choose = choose(0,1)
		if attack_choose = 0
		{
			targetX = oPlayer.x
			targetY = oPlayer.y
			var dir = point_direction(x, y, targetX, targetY);
			attackStart = true
			sprint_x_vel = lengthdir_x(sprintSpeed, dir);
			sprint_y_vel = lengthdir_y(sprintSpeed, dir);
			stuckRunning = true
			sprint_timer = 0
		}
		if attack_choose = 1
		{
			attackStart = true
			if create_spikes = false
			{
				shockwave_timer = 0
				create_spikes = true
				for(var i = 0; i < 20; i++)
				{
					var _speed = 4
					var _spike = instance_create_layer(x,y,"Enemies",oCrabSpikes)
					_spike.x_vel = lengthdir_x(_speed, 180 + (i * 10));
					_spike.y_vel = lengthdir_y(_speed, 180 + (i * 10));
				}
			}
		}
	}
	
	if stuckRunning = true
	{
		sprint_to_player()
	}
	
	if returnBack = true and pause = false
	{
		return_back()
	}
	
	if sprint_timer >= 20
	{
		pause = false
	}
	if shockwave_timer >= 40 and create_spikes = true
	{
		attackStart = false
		create_spikes = false
	}
}