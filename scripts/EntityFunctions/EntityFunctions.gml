function damage_enemy(_sid, _damage, _knockForce, _time){
	// damage the target, and return the dead status
	//@arg sid  real  source_id
	//@arg damage  real  how much damage to deal
	//@arg knockForce  real  knockback distance
	//@arg time  real  how long to knockback the target
	
	enemyHealth -= _damage;
	if enemyHealth <= 0
	{
		//heal player if they have that artefact
		if (instance_exists(oPlayer) && oPlayer.artefacts.createHealth.enabled)
		{
			oPlayer.enemiesKilled += 1;
			//every n without resetting enemiesKilled - so if it was 8, this would trigger on 8, 16, 24, 32 etc.
			if oPlayer.enemiesKilled mod oPlayer.artefacts.createHealth.enemiesToKill[oPlayer.artefacts.createHealth.tier - 1] == 0 {
				instance_create_layer(x,y,"Player",oHealthCapsule);
			}
		}
		audio_play_sound(KillEnemy,0,false)
		global.playerScore += enemyScore
		if instance_exists(oPlayer)
		{
			if oPlayer.artefacts.enemiesExplode.enabled
			{
				var _explosion = instance_create_layer(x,y,"Enemies", oExplosion);
				_explosion.canDamagePlayer = false;
				_explosion.sprite_index = sPlayerExplosion;
				_explosion.image_xscale = oPlayer.artefacts.enemiesExplode.explosionRadius[oPlayer.artefacts.enemiesExplode.tier - 1];
				_explosion.image_yscale = oPlayer.artefacts.enemiesExplode.explosionRadius[oPlayer.artefacts.enemiesExplode.tier - 1];
			}
		}
		oRoomLoadManager.enemies_in_room--;
		instance_destroy()
	}
	else
	{
		audio_play_sound(EnemyDamage,0,false,1,0,choose(1.5,1.7,1.9))
		if _knockForce != 0
		{
			path_end()
			//Set knockback distance
			var _dir = point_direction(_sid.x, _sid.y, x, y)
			x_vel += lengthdir_x(_knockForce, _dir)
			y_vel += lengthdir_y(_knockForce, _dir)
			alert = true
			calc_path_delay = _time
			knockback_time = _time
		}
	}
}

function checkForPlayer(){
	if (oRoomLoadManager.door_update_timer <= 0) {
		var _dis = distance_to_object(oPlayer)
		
		//Can we start chasing? Or are we already alert and out of attack dis?
		if ((_dis <= alert_dis) or alert) and (_dis > attack_dis)
		{
			//Enemy is now alert
			alert = true
			
			//Should we calc our path?
			if calc_path_timer-- <= 0
			{
				//Reset timer
				calc_path_timer = calc_path_delay_standard
			
				//Can we make a path to the player?
				if instance_exists(oPlayer)
				{
					var _foundPlayer = mp_grid_path(global.mp_grid, path, x, y, oPlayer.x, oPlayer.y, true);
		
					//Start path if we can reach player
					if _foundPlayer
					{
						path_start(path, enemySpeed, path_action_stop, false)	
					}
				}
			}
		}
		else
		{
			//Are we close enough to atack?
			if _dis <= attack_dis
			{
				path_end()
			}
		}
		
		if global.pause || global.hitstop
		{
			path_end()
		}
	}
}

function draw_ext(_damaged_colour = c_white) {
	if (variable_instance_exists(id, "damageFlashTimer") && damageFlashTimer > 0) {
		shader_set(shdColourReplace);
		shader_set_uniform_f_array(_uniColour, colour_to_rgb(_damaged_colour));
		draw_self()
		shader_reset();
	} else {
		draw_self();
	}
}

