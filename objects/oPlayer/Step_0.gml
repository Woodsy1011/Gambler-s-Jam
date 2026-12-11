if global.pause == false && global.hitstop == false
{
	switch player_state 
	{
		//---------- NORMAL PLAYER STATE ----------//
		case states.normal:
			
			//-----User Inputs-----
			#region
			var _hinput = keyboard_check(ord("D")) - keyboard_check(ord("A"));
			var _vinput = keyboard_check(ord("S")) - keyboard_check(ord("W"));
			
			var _attack_input = bool(mouse_check_button_pressed(mb_left) + keyboard_check_pressed(vk_space));
			#endregion
			
			
			//-----Diagonal Speed Limit-----
			#region
			var magnitude = sqrt(sqr(_hinput) + sqr(_vinput)); //get the length of input vector
			if (magnitude > 1) {	 //only normalise if a key is being pressed
				_hinput /= magnitude; //normalize inputs
				_vinput /= magnitude;
			}
			#endregion
				
			//-----X Velocity-----
			#region
			//accelerate up to move_speed
			if (_hinput != 0 && abs(x_vel) < (move_speed*move_speed_mult)) {
				x_vel += move_acceleration * _hinput;
				
				//max out speed
				if (abs(x_vel) > (move_speed*move_speed_mult)) {
					x_vel = (move_speed*move_speed_mult) * sign(x_vel);
				}
				
			//decelerate down to 0
			} else {
				x_vel -= move_deceleration * sign(x_vel);
				
				//set speed to 0
				if (abs(x_vel) < move_deceleration) {
					x_vel = 0;
				}
			}
			#endregion
			
			//-----Y Velocity-----
			#region
			//accelerate up to move_speed
			if (_vinput != 0 && abs(y_vel) < (move_speed*move_speed_mult)) {
				y_vel += move_acceleration * _vinput;
				
				//max out speed
				if (abs(y_vel) > (move_speed*move_speed_mult)) {
					y_vel = (move_speed*move_speed_mult) * sign(y_vel);
				}
			
			//decelerate down to 0
			} else {
				y_vel -= move_deceleration * sign(y_vel);
				
				//set speed to 0
				if (abs(y_vel) < move_deceleration) {
					y_vel = 0;
				}
			}
			#endregion
			
			//-----Collision / Movement-----
			#region
			//X collision
            if (!check_tile_collision(x + x_vel, y)) {
				x += x_vel;
			} else {
				while (!check_tile_collision(x + x_vel, y)) {
					x += sign(x_vel)
				}
				x_vel = 0;
			}
			
			//Y collision
			if (!check_tile_collision(x, y + y_vel)) {
				y += y_vel;
			}
			else
			{
				while (!check_tile_collision(x, y + y_vel)) {
					y += sign(y_vel);
				}
				y_vel = 0;
			}
			#endregion
			
			//-----Attack-----
			#region
			if (_attack_input && attackDelay <= 0) {
				attackDelay = maxattackDelay * attack_speed_mult;
				for (var i = 0; i < array_length(swords); i++) {
					swords[i].trigger_attack = true;
				}
				
				//fire bullets. probably quite inefficient but i dont really care
				if artefacts.shootBullets.enabled
				{
					for (var i = 0; i < artefacts.shootBullets.bulletsToFire[artefacts.shootBullets.tier - 1]; i++) {
						for (var j = 0; j < sword_count; j++) {
							var bulletSpeed = 7
							var bullet = instance_create_layer(x,y,"Player",oPlayerBullet)
							var dir = point_direction(x, y, mouse_x, mouse_y) + swords[j].angle_offset;
							switch artefacts.shootBullets.bulletsToFire[artefacts.shootBullets.tier - 1] {
								case 2:
									dir += (i == 0 ? -bulletAngleOffset / 2 : bulletAngleOffset / 2);
								break;
								case 3:
									dir += bulletAngleOffset * (i - 1);
								break;
								case 5:
									dir += bulletAngleOffset * (i - 2);
								break;
							}
							bullet.x_vel = lengthdir_x(bulletSpeed, dir);
							bullet.y_vel = lengthdir_y(bulletSpeed, dir);
						}
					}
				}
				audio_play_sound(SwordSound,0,false,1,0,choose(1.2,1.5,1.7,2))
			
			}
			
			if (attackDelay > 0) {
				attackDelay -= 1;
			}
			
			#endregion
					
			//-----Health-----
			#region
			//When touching an enemy reduce health and make player temporarily invulnerable
			if (instance_place(x,y,pEnemy) && instance_place(x,y,pEnemy).canDamagePlayer && !invulnerable) 
			{
				playerHealth -= 1;
				audio_play_sound(PlayerDamage,0,false,1.3,0,choose(1,1.3,1.6))
				invulnerable = true;
				invulnerableTimer = invulnerableTimerMax;
				//flash white
				damageFlashTimer = damageFlashTimerMax;
				
				camera_shake(8, 20, 0.4);
			}
			
			
			//-----Swords-----
			if (sword_count < artefacts.multiSword.tier + 1) {
				var _sword;
				while (sword_count < artefacts.multiSword.tier + 1) {
					_sword = instance_create_layer(x, y, "Player", oSword);
					_sword.sword_id = array_length(swords) + 1;
					array_push(swords, _sword);
					sword_count++
				}
			}
			
			
			//Timer reducing invulnerability
			#region
			if (invulnerableTimer > 0)
			{
				invulnerableTimer -= 1;
			}
			
			//When timer is zero make player vulnerable again
			invulnerable = invulnerableTimer > 0;
			#endregion
			
			//flash white when hit
			if (damageFlashTimer > 0) {
				damageFlashTimer--;
			}
			
			//Destroy when no health
			if (playerHealth <= 0)
			{
				if artefacts.secondWind.enabled = true and usedSecondWind = false
				{
					usedSecondWind = true
					//heal cursed hearts
					if artefacts.cursedWind.enabled = true {
						corruptHearts -= artefacts.cursedWind.cursedRestored[artefacts.cursedWind.tier - 1];
						playerHealthMax += artefacts.cursedWind.cursedRestored[artefacts.cursedWind.tier - 1];
						if corruptHearts < 0 {
							corruptHearts = 0
						}
					}
					//heal hearts
					playerHealth = artefacts.secondWind.heartsRestored[artefacts.secondWind.tier - 1];
					if playerHealth > playerHealthMax
					{
						playerHealth = playerHealthMax
					}
				}
				else
				{
					audio_play_sound(PlayerDie,0,false)
					instance_destroy();
					for (var i = 0; i < array_length(swords); i++) {
						instance_destroy(swords[i]);
					}
					instance_create_layer(0, 0, "Managers", oDeathMenu)
				}
			}
			
			#endregion
			
			
			//-----Sprite Controls-----
			#region
			//turn transparent when invulnerable
			//image_alpha = invulnerable ? 0.7 : 1;
			if x_vel != 0 || y_vel != 0
			{
				sprite_index = sPlayerRunChibiVersion
			}
			else
			{
				sprite_index = sPlayerIdleChibiVersion
			}
			
			if _hinput > 0
			{
				image_xscale = 1
			}
			if _hinput < 0
			{
				image_xscale = -1
			}
			image_speed = 1
			#endregion
			
			
		break;
		
		
		
		
		//---------- IN SHOP STATE ----------//
		case states.in_shop:
			//nothing cos no shop
			image_speed = 0
			image_index = 0
			sprite_index = sPlayerIdleChibiVersion
		break;
	}
}
else
{
	image_speed = 0
}