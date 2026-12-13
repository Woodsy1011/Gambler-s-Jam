enemyHealthMax = 1
x_vel = 0
y_vel = 0
knockback_time = 0;

invulnerable = false
invulnerableTimer = 0
invulnerableTimerMax = 20

attackDistance = 10
attackActive = false

damageFlashTimer = 0;
damageFlashTimerMax = 8;

playWallHitSound = true;

fireDurationTimer = 0
fireDurationTimerMax = 240
baseFireDamage = 0.2;
fireDamage = baseFireDamage;
fireDamageInterval = 20
fireDamageIntervalTimer = 0

_uniColour = shader_get_uniform(shdColourReplace, "u_replaceColour");

//Variables for path finding
enemyPathVariables = function()
{
	//Are we chasing the player
	alert = false
	//Distance we can start chasing
	alert_dis = 300
	//Distance we stop from the player
	attack_dis = 18
	//Create path resource
	path = path_add()
	//Set delay for calculating path
	calc_path_delay_standard = 5
	calc_path_delay = 5
	//Set a timer for when we calc a path
	calc_path_timer = irandom(5)
}

enemyDamage = function()
{
	if ((place_meeting(x, y, oSwordSlash) 
	|| place_meeting(x, y, oPlayerBullet) 
	|| instance_place(x, y, oExplosion)) 
	&& !invulnerable) {
		camera_shake(16, 20, 1);
			
		
		//-----Bullet------
		#region
		var _bullet = instance_place(x, y, oPlayerBullet)
		if _bullet != noone
		{
			invulnerable = true;
			invulnerableTimer = invulnerableTimerMax;
		
			//flash white when hit
			damageFlashTimer = damageFlashTimerMax;
			if _bullet.sprite_index = sEnemyFireBall
			{
				instance_create_layer(x,y,"Enemies", oExplosion, {
					image_xscale : _bullet.explosionSize,
					image_yscale : _bullet.explosionSize,
				});
			}
			show_debug_message("Bullet Damage")
			damage_enemy(_bullet, 0.5, enemyKnockbackForce, enemyKBStunnedTime);
			
			if instance_exists(oPlayer)
			{
				if oPlayer.artefacts.bulletsExplode.enabled
				{
					var _explosion = instance_create_layer(x,y,"Enemies", oExplosion)
			
					_explosion.image_xscale = _bullet.explosionSize * oPlayer.artefacts.bulletsExplode.explosionRadius[oPlayer.artefacts.bulletsExplode.tier - 1];
					_explosion.image_yscale = _bullet.explosionSize * oPlayer.artefacts.bulletsExplode.explosionRadius[oPlayer.artefacts.bulletsExplode.tier - 1];
					_explosion.sprite_index = sPlayerExplosion
					_explosion.canDamagePlayer = false
				}
			}
			instance_destroy(_bullet)
		}
		#endregion
		
		
		//-----Explosion-----
		#region
		var _explosion = instance_place(x, y, oExplosion)
		if _explosion != noone and !invulnerable
		{
			if _explosion.canDamagePlayer = false
			{
				invulnerable = true;
				invulnerableTimer = invulnerableTimerMax;
			
				//flash white when hit
				damageFlashTimer = damageFlashTimerMax;
				show_debug_message("Explosion Damage")
				damage_enemy(_explosion, 2, enemyKnockbackForce, enemyKBStunnedTime);
			}
		}
		#endregion
		
		
		//-----Sword-----
		#region
		var _sword = instance_place(x, y, oSwordSlash)
		if _sword != noone
		{
            if (!line_check_tile_collision(x, y, oPlayer.x, oPlayer.y))
			{
				invulnerable = true;
				invulnerableTimer = invulnerableTimerMax;
				//flash white when hit
				damageFlashTimer = damageFlashTimerMax;
				show_debug_message("Sword Damage")
				damage_enemy(oPlayer, (1*oPlayer.sword_damage_mult), enemyKnockbackForce, enemyKBStunnedTime);
				if (!oPlayer.hitstopOccured) {
					oPlayer.hitstopOccured = true;
					trigger_hitstop(5);
				}
				if instance_exists(oPlayer)
				{
					if oPlayer.artefacts.fireSword.enabled
					{
						fireDurationTimer = fireDurationTimerMax
						fireDamage = oPlayer.artefacts.fireSword.fireDamage[oPlayer.artefacts.fireSword.tier - 1];
					}
				}
			}
			else if (playWallHitSound) 
			{
				//if there is a wall in the way, play a sound effect instead
				playWallHitSound = false;
				alarm_set(10, 15);
				audio_play_sound(WallBlock, 0, false, 0.75, 0, 0.6);
			}
		}
		#endregion
	}
	
	
	//get set on fire by player sword slash
	if place_meeting(x,y,oSwordSlashFire)
	{
		fireDurationTimer = fireDurationTimerMax
		damageFlashTimer = damageFlashTimerMax;
	}
	
	//tick down fire over time and take damage
	if fireDurationTimer > 0
	{
		fireDurationTimer--
		if fireDamageIntervalTimer > 0
		{
			fireDamageIntervalTimer--
		
		//reaches 0, do damage and reset interval
		} else {
			fireDamageIntervalTimer = fireDamageInterval;
			damageFlashTimer = damageFlashTimerMax;
			damage_enemy(oPlayer, fireDamage, 0, 0);
			var particle_x = 1
			var particle_y = 1
			part_particles_create(global.sparks_particle_system, x - particle_x, y, global.sprk_part_small, 3);
			part_particles_create(global.sparks_particle_system, x - particle_x, y, global.sprk_part_big, 2);
			part_particles_create(global.sparks_particle_system, x, y + particle_y, global.sprk_part_ember, 1);
			part_particles_create(global.sparks_particle_system, x, y + particle_y, global.sprk_part_small, 3);
			part_particles_create(global.sparks_particle_system, x, y + particle_y, global.sprk_part_big, 2);
			part_particles_create(global.sparks_particle_system, x + particle_x, y, global.sprk_part_small, 3);
			part_particles_create(global.sparks_particle_system, x + particle_x, y, global.sprk_part_ember, 1);
			part_particles_create(global.sparks_particle_system, x + particle_x, y, global.sprk_part_big, 2);
			
			part_particles_create(global.sparks_particle_system, x - particle_x - 2, y, global.sprk_part_small, 3);
			part_particles_create(global.sparks_particle_system, x - particle_x - 2, y, global.sprk_part_big, 2);
			part_particles_create(global.sparks_particle_system, x, y + particle_y + 2, global.sprk_part_ember, 1);
			part_particles_create(global.sparks_particle_system, x, y + particle_y + 2, global.sprk_part_small, 3);
			part_particles_create(global.sparks_particle_system, x, y + particle_y + 2, global.sprk_part_big, 2);
			part_particles_create(global.sparks_particle_system, x + particle_x + 2, y, global.sprk_part_small, 3);
			part_particles_create(global.sparks_particle_system, x + particle_x + 2, y, global.sprk_part_ember, 1);
			part_particles_create(global.sparks_particle_system, x + particle_x + 2, y, global.sprk_part_big, 2);
			//flash white when hit
		}
		
	} else {
		//reset fire damage, as player can increase their fire damage from different attacks
		fireDamage = baseFireDamage;
	}
	
	//flash white when hit
	if (damageFlashTimer > 0) {
		damageFlashTimer--;
	}
}

knockbackMovement = function()
{
	
	if knockback_time > 0
	{
		knockback_time--
		path_end()
	}
	
	
	//-----Applies velocity to x and y with collision checks-----
	
    #region
    //X collision
    if (!check_tile_collision(x + x_vel, y) && !check_door_collision(x + x_vel, y)) {
        x += x_vel;
    } else {
        while (!check_tile_collision(x + x_vel, y) && !check_door_collision(x + x_vel, y)) {
            x += sign(x_vel)
        }
        x_vel = 0;
    }
    
    //Y collision
    if (!check_tile_collision(x, y + y_vel) && !check_door_collision(x + x_vel, y)) {
        y += y_vel;
    }
    else
    {
        while (!check_tile_collision(x, y + y_vel) && !check_door_collision(x + x_vel, y)) {
            y += sign(y_vel);
        }
        y_vel = 0;
    }
    #endregion
	
	
	//Applies decleration to velocity
	x_vel -= enemyKBDeceleration * sign(x_vel);
	y_vel -= enemyKBDeceleration * sign(y_vel);
	
	
	//Checks if stopped
	if abs(x_vel) < enemyKBDeceleration
	{
		x_vel = 0
	}
	if abs(y_vel) < enemyKBDeceleration
	{
		y_vel = 0
	}
}

enemyAttack = function()
{
	var _dis = distance_to_object(oPlayer)
	if _dis < attackDistance && oRoomLoadManager.door_update_timer <= 0
	{
		attackActive = true
	}
	else
	{
		attackActive = false
	}
}

