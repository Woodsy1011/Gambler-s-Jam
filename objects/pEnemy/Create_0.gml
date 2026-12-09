enemyHealthMax = 1
x_vel = 0
y_vel = 0
knockback_time = 0;

attackDistance = 10
attackActive = false

damageFlashTimer = 0;
damageFlashTimerMax = 8;

playWallHitSound = true;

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
	if (place_meeting(x, y, oSwordSlash) && !invulnerable) {
		//take damage if hit by sword, not invulnerable and there isn't a wall in the way
		if (collision_line(x, y, oPlayer.x, oPlayer.y, oWall, false, false) == noone) {
			invulnerable = true;
			invulnerableTimer = invulnerableTimerMax;
			
			//flash white when hit
			damageFlashTimer = damageFlashTimerMax;
			
			damage_enemy(oPlayer, 1, enemyKnockbackForce, enemyKBStunnedTime);
			trigger_hitstop(6);
			camera_shake(16, 20, 1);
			
		//if there is a wall in the way, play a sound effect instead
		} else if (playWallHitSound) {
			playWallHitSound = false;
			alarm_set(10, 15);
			audio_play_sound(WallBlock, 0, false, 0.75, 0, 0.6);
		}
		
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
	
	//X collisions
	if (!place_meeting(x + x_vel, y, pWall)) {
		x += x_vel;
	} else {
		while (!place_meeting(x + sign(x_vel), y, pWall)) {
			x += sign(x_vel)
		}
		x_vel = 0;
	}
	
	
	//Y collisions
	if (!place_meeting(x, y + y_vel, pWall)) {
		y += y_vel;
	}
	else
	{
		while(!place_meeting(x, y + sign(y_vel), pWall)) {
			y += sign(y_vel);
	
		}
		y_vel = 0;
	}
	
	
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
	if _dis < attackDistance
	{
		attackActive = true
	}
	else
	{
		attackActive = false
	}
}