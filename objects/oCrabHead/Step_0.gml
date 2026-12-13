if global.pause = false and instance_exists(oPlayer)
{
	enemyDamage()
	attackTimer++
	//-----Invulnerability-----
	#region
	if (invulnerableTimer > 0)
	{
		invulnerableTimer -= 1;
	}

	//When timer is zero make player vulnerable again
	invulnerable = invulnerableTimer > 0;
	#endregion
	
	//----------Choosing/Initiating Attack----------
	#region
	if attackActive = true and attackStart = false
	{
		sprint_attack_active = false
		shockwave_attack_active = false
		spawn_enemies_active = false
		pincer_attack_active = false
		
		attackStart = true
		attackTimer = 0
		// 0 = sprint, 1 = shockwave, 2 = enemies, 3 = pincer
		if point_distance(x,y + 20,oPlayer.x,oPlayer.y) >= 150
		{
			if point_distance(x + 100,y + 20,oPlayer.x,oPlayer.y) >= 150
			{
				if point_distance(x - 100,y + 20,oPlayer.x,oPlayer.y) >= 150
				{
					randomise();
					attack_choose = choose(0,1,2)
				}
				else
				{
					randomise();
					attack_choose = choose(0,1,3,3)
				}
			}
			else
			{
				randomise();
				attack_choose = choose(0,1,3,3)
			}
		}
		else
		{
			randomise();
			attack_choose = choose(0,1,3,3)
		}
		
		//----------Sprint Attack----------
		if attack_choose = 0
		{
			sprint_attack_active = true
			targetX = oPlayer.x
			targetY = oPlayer.y
			var dir = point_direction(x, y, targetX, targetY);
			sprint_x_vel = lengthdir_x(sprintSpeed, dir);
			sprint_y_vel = lengthdir_y(sprintSpeed, dir);
			stuckRunning = true
		}
		//----------Shockwave Attack----------
		if attack_choose = 1
		{
			shockwave_attack_active = true
			if create_spikes = false
			{
				create_spikes = true
				var number_of_spikes = 14 //For some reason make it one less than you want
				for(var i = 0; i < number_of_spikes + 1; i++)
				{
					var _speed = 4
					var _spike = instance_create_layer(x,y,"Enemies",oCrabSpikes)
					_spike.x_vel = lengthdir_x(_speed, 180 + (i * (180/number_of_spikes)));
					_spike.y_vel = lengthdir_y(_speed, 180 + (i * (180/number_of_spikes)));
				}
			}
		}
		//----------Spawn Enemies----------
		if attack_choose = 2
		{
			spawn_enemies_active = true
			var number_of_enemies = 3
			for(var i = 0; i < number_of_enemies; i++)
			{
				var _enemy = instance_create_layer(x,y,"Enemies",oEnemyFollow)
				_enemy.alert = true
			}
		}
		//---------Pincer Attack---------
		if attack_choose = 3
		{
			pincer_attack_active = true
			targetX = oPlayer.x
			targetY = oPlayer.y
			randomise();
			var left_right = choose(0,1)
			//Left
			if left_right = 0
			{
				var _dir = point_direction(clp.x, clp.y, targetX, targetY);
				var pincer_speed = 7
				clp.x_vel = lengthdir_x(pincer_speed, _dir);
				clp.y_vel = lengthdir_y(pincer_speed, _dir);
				clp.max_distance = 100
				instance_create_layer(clp.x,clp.y,"Enemies", oPincerHitBoxLeft)
			}
			//Right
			if left_right = 1
			{
				var _dir = point_direction(crp.x, crp.y, targetX, targetY);
				var pincer_speed = 7
				crp.x_vel = lengthdir_x(pincer_speed, _dir);
				crp.y_vel = lengthdir_y(pincer_speed, _dir);
				crp.max_distance = 100
				instance_create_layer(crp.x,crp.y,"Enemies", oPincerHitBoxRight)
			}
		}
	}
	#endregion
	
	//----------Sprint Attack Timing----------
	#region
	if stuckRunning = true
	{
		sprint_to_player()
	}
	
	if returnBack = true and pause = false
	{
		return_back()
	}
	
	if attackTimer >= 20 and sprint_attack_active = true
	{
		pause = false
	}
	
	if attackTimer >= 20 and back_to_start = true
	{
		back_to_start = false
		attackStart = false
	}
	#endregion
	
	//----------Shockwave Attack Timing----------
	if attackTimer >= 120 and shockwave_attack_active = true
	{
		attackStart = false
		create_spikes = false
	}
	
	//----------Spawn Enemies Timing----------
	if attackTimer >= 150 and spawn_enemies_active = true
	{
		attackTimer = 0
		attackStart = false
		spawn_enemies_active = false
	}
	
	//----------Pincer Attack Timing----------
	if attackTimer >= 120 and pincer_attack_active = true
	{
		attackTimer = 0
		attackStart = false
		pincer_attack_active = false
	}
}