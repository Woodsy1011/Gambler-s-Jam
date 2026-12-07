enemyHealth = 1


enemyDamage = function()
{
	if (place_meeting(x,y,oPlayerBullet))
	{
		var bullet = instance_place(x, y, oPlayerBullet)
		if (bullet != -1)
		{ 
			instance_destroy(bullet)
		}
		enemyHealth -= 1
	}
	
	if (place_meeting(x, y, oSwordSlash) && !invulnerable) {
		enemyHealth -= 1;
		invulnerable = true;
		invulnerableTimer = invulnerableTimerMax;
		
		var _dist = 32;
		var _dir = point_direction(oSwordSlash.x, oSwordSlash.y, x, y);
		x_vel = lengthdir_x(_dist, _dir);
		y_vel = lengthdir_y(_dist, _dir);
		
		trigger_hitstop(4);
		camera_shake(6, 20, 0.4);
	}
	
	if (enemyHealth <= 0)
	{
		if instance_exists(oPlayer)
		{
			oPlayer.playerScore += enemyScore
		}
		instance_destroy()
	}
}