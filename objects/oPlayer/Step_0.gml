//glow
if (variable_global_exists("level") && global.level >= 3) {
	draw_light_radial(c_grey, x, y, 30)
}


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
			var _dash_input = bool(mouse_check_button_pressed(mb_right) + keyboard_check_pressed(vk_shift)) * artefacts.playerDash.enabled;
			#endregion
			
			
			if (oRoomLoadManager.target_door_open == false && oRoomLoadManager.door_update_timer >= 40) {
				var _xdiff = oRoomLoadManager.room_positions[oRoomLoadManager.player_room_coords[0]][oRoomLoadManager.player_room_coords[1]][0] - x;
				var _ydiff = oRoomLoadManager.room_positions[oRoomLoadManager.player_room_coords[0]][oRoomLoadManager.player_room_coords[1]][1] - y;
				
				if (abs(_xdiff) > abs(_ydiff)) {
					_hinput = sign(_xdiff);
				} else {
					_vinput = sign(_ydiff);
				}
			}
			
			
			//-----Diagonal Speed Limit-----
			#region
			var magnitude = sqrt(sqr(_hinput) + sqr(_vinput)); //get the length of input vector
			if (magnitude > 1) {	 //only normalise if a key is being pressed
				_hinput /= magnitude; //normalize inputs
				_vinput /= magnitude;
			}
			#endregion
			
			
			//----------Regular walking movement----------
			#region
			if (!_dash_input && !is_dashing) {
				
				//-----X Velocity-----
				#region
				//accelerate up to move_speed
				if (_hinput != 0 && abs(x_vel) < (move_speed*move_speed_mult)) {
					x_vel += move_acceleration * _hinput * move_speed_mult;
					
					//max out speed
					if (abs(x_vel) > (move_speed*move_speed_mult)) {
						x_vel = (move_speed*move_speed_mult) * sign(x_vel);
					}
					
				//decelerate down to 0
				} else {
					x_vel -= move_deceleration * sign(x_vel) * move_speed_mult;
					
					//set speed to 0
					if (abs(x_vel) < move_deceleration * move_speed_mult) {
						x_vel = 0;
					}
				}
				#endregion
				
				//-----Y Velocity-----
				#region
				//accelerate up to move_speed
				if (_vinput != 0 && abs(y_vel) < (move_speed*move_speed_mult)) {
					y_vel += move_acceleration * _vinput ;
					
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
				
				
				
			//---------- dashing ---------- 
			} else {
				
				if (_dash_input && !is_dashing && artefacts.playerDash.enabled) {
					if artefacts.dashBomb.enabled = true
					{
						if artefacts.dashBomb.tier = 1
						{
							if (irandom(99) < artefacts.dashBomb.bombChance[0])
							{
								instance_create_layer(x,y,"Enemies",oBomb)
							}
						}
						if artefacts.dashBomb.tier = 2
						{
							if (irandom(99) < artefacts.dashBomb.bombChance[1])
							{
								instance_create_layer(x,y,"Enemies",oBomb)
							}
						}
						if artefacts.dashBomb.tier = 3
						{
							if (irandom(99) < artefacts.dashBomb.bombChance[2])
							{
								instance_create_layer(x,y,"Enemies",oBomb)
							}
						}
						if artefacts.dashBomb.tier = 4
						{
							instance_create_layer(x,y,"Enemies",oBomb)
						}
					}
					is_dashing = true;
					do_dash_effect = true;
					dash_calculated = false;
					time_dashing = 0;
				}
				
				//brief invulnerability
				if (time_dashing <= 10 + artefacts.playerDash.tier) {
					invulnerable = true;
					invulnerableTimer = 2;
				}
				
				//initial velocity calculation
				if (!dash_calculated) {
					dash_calculated = true;
					dash_speed = 16 * artefacts.playerDash.dashDistance[artefacts.playerDash.tier - 1];
					dash_base_deceleration = 0.9 * artefacts.playerDash.dashDistance[artefacts.playerDash.tier - 1];
					dash_end_deceleration = 1.25 * artefacts.playerDash.dashDistance[artefacts.playerDash.tier - 1];
					
					//regular keyboard input
					x_vel = _hinput * dash_speed;
					y_vel = _vinput * dash_speed;
					
					image_xscale = x_vel != 0 ? -sign(x_vel) : image_xscale;
				}
				
				
				//regular dashing
				if (time_dashing <= 20) {
					var dir = point_direction(x, y, x + x_vel, y + y_vel);
					x_vel -= lengthdir_x(dash_base_deceleration, dir);
					y_vel -= lengthdir_y(dash_base_deceleration, dir);
					
					if (abs(x_vel) <= dash_base_deceleration) {
						x_vel = 0;
					}
					if (abs(y_vel) <= dash_base_deceleration) {
						y_vel = 0;
					}
				
				//after enough time, transition to normal movement
				} else {
					var dir = point_direction(x, y, x + x_vel, y + y_vel);
					x_vel -= lengthdir_x(dash_end_deceleration, dir);
					y_vel -= lengthdir_y(dash_end_deceleration, dir);
					
					//allow movement if both velocity vectors are sufficiently low
					if (abs(max(abs(x_vel), abs(y_vel))) < 1 + (max(abs(x_vel), abs(y_vel)) - min(abs(x_vel), abs(y_vel)))) {
						//horizontal movement
						if (_hinput != 0) {
							x_vel += lengthdir_x(dash_end_deceleration, dir);
							x_vel += _hinput * ((_hinput == sign(x_vel) || x_vel = 0) ? move_acceleration : move_deceleration);	//decelerates if trying to go in other direction
							x_vel = clamp(x_vel, -move_speed / magnitude, move_speed / magnitude);	//normalise velocities
						
						//block movement
						} else {
							x_vel = 0;
							x = round(x);
						}
						
						//vertical movement
						if (_vinput != 0) {
							y_vel += lengthdir_y(dash_end_deceleration, dir);
							y_vel += _vinput * ((_vinput == sign(y_vel) || y_vel = 0) ? move_acceleration : move_deceleration);	//decelerates if trying to go in other direction
							y_vel = clamp(y_vel, -move_speed / magnitude, move_speed / magnitude);	//normalise velocities
						
						//block movement
						} else {
							y_vel = 0;
							y = round(y);
						}
					}
				}
				
				//stop dashing after 50 frames, or 10 if trying to move
				if (time_dashing >= 50 || (((_hinput) != 0 || abs(_vinput) != 0)) && time_dashing >= 10) {
					is_dashing = false;
					dash_calculated = false;
				}
				
				//dash effect
				if ((time_dashing < 6 || time_dashing % 2 == 0)) {
					if (array_length(prev_positions) > 0) {
						if (x != prev_positions[array_length(prev_positions) - 1][0] || y != prev_positions[array_length(prev_positions) - 1][1]) {
							array_push(prev_positions, [x, y, image_xscale]);
						}
					} else {
						array_push(prev_positions, [x, y, image_xscale]);
					}
				}
				
				
			}
			
			time_dashing++;
			if (time_dashing >= 12 || (!is_dashing && time_dashing >= 30)) {
				do_dash_effect = false;
			}
			#endregion
			
			
			
			
			
			//-----Collision / Movement-----
			#region
			//X collision
            if (!check_tile_collision(x + x_vel, y) && !check_door_collision(x + x_vel, y) && !place_meeting(x + x_vel, y, oWall)) {
				x += x_vel;
			} else {
				while (!check_tile_collision(x + x_vel, y) && !check_door_collision(x + x_vel, y) && !place_meeting(x + x_vel, y, oWall)) {
					x += sign(x_vel)
				}
				x_vel = 0;
			}
			
			//Y collision
			if (!check_tile_collision(x, y + y_vel) && !check_door_collision(x, y + y_vel) && !place_meeting(x, y + y_vel, oWall)) {
				y += y_vel;
			}
			else
			{
				while (!check_tile_collision(x, y + y_vel) && !check_door_collision(x, y + y_vel) && !place_meeting(x, y + y_vel, oWall)) {
					y += sign(y_vel);
				}
				y_vel = 0;
			}
			#endregion
			
			
			//-----Attack-----
			#region
			if (_attack_input && attackDelay <= 0) {
				hitstopOccured = false;
				attackDelay = maxattackDelay/attack_speed_div;
				for (var i = 0; i < array_length(swords); i++) {
					swords[i].trigger_attack = true;
					swords[i].side = swords[0].side;
					swords[i].target_side = swords[0].target_side;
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
				audio_play_sound(SwordSound,0,false,1,0,choose(1.2,1.5,1.7,2) / sword_range_mult)
			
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
					_sword.side = -swords[0].side;
					_sword.target_side = -swords[0].target_side;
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
			image_speed = 0
			image_index = 0
			sprite_index = sPlayerIdleChibiVersion
		break;
		
		
		//---------- IN UPGRADES STATE ----------//
		case states.in_upgrades:
			image_speed = 0
			image_index = 0
			image_alpha = 0
			sprite_index = sPlayerIdleChibiVersion
		break;

	}
}
else
{
	image_speed = 0
}