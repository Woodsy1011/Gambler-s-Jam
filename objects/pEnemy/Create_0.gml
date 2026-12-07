enemyHealthMax = 1
enemyHealth = enemyHealthMax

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
	//Move speed
	enemySpeed = 1
	//Set delay for calculating path
	calc_path_delay = 30
	//Set a timer for when we calc a path
	calc_path_timer = irandom(60)
}

enemyDamage = function()
{
	if (place_meeting(x,y,oPlayerBullet))
	{

	}
	
	if (place_meeting(x, y, oSwordSlash) && !invulnerable) {
		
		invulnerable = true;
		invulnerableTimer = invulnerableTimerMax;
		
		var _dist = 32;
		var _dir = point_direction(oSwordSlash.x, oSwordSlash.y, x, y);
		x_vel = lengthdir_x(_dist, _dir);
		y_vel = lengthdir_y(_dist, _dir);
		
		trigger_hitstop(4);
		camera_shake(6, 20, 0.4);
	}
}