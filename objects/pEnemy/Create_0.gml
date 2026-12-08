enemyHealthMax = 1
enemyHealth = enemyHealthMax
x_vel = 0
y_vel = 0
knockback_drag = 0.9
knockback_time = 0

attackDistance = 10
attackActive = false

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
	calc_path_delay = 10
	//Set a timer for when we calc a path
	calc_path_timer = irandom(60)
}

enemyDamage = function()
{
	if (place_meeting(x, y, oSwordSlash) && !invulnerable) {
		
		invulnerable = true;
		invulnerableTimer = invulnerableTimerMax;
		
		damage_enemy(oPlayer, 1, 10, knockbackForce)
		
		trigger_hitstop(4);
		camera_shake(6, 20, 0.4);
	}
}

knockbackMovement = function()
{
	//Applies velocity to x and y
	x += x_vel
	y += y_vel
	
	//Applies drag to velocity
	x_vel *= knockback_drag
	y_vel *= knockback_drag
	
	//Checks if stopped
	if abs(x_vel) < 0.1
	{
		x_vel = 0
	}
	if abs(y_vel) < 0.1
	{
		y_vel = 0
	}
	
	if knockback_time > 0
	{
		knockback_time--
		path_end()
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