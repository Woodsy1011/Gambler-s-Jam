if global.pause == false && global.hitstop == false
{
	image_speed = 1
	checkForPlayer()
	enemyDamage()
	knockbackMovement()
	
	
	//-----Invulnerability-----
	#region
	if (invulnerableTimer > 0)
	{
		invulnerableTimer -= 1;
	}
	
	//When timer is zero make player vulnerable again
	invulnerable = invulnerableTimer > 0;
	#endregion
	
	
	//-----Destroy-----
	#region
	if instance_exists(oPlayer)
	{
		if place_meeting(x,y,oPlayer) and startTimer = false and oRoomLoadManager.door_update_timer <= 0
		{
			startTimer = true
			//sound is played in explosion object for consistency
			instance_create_layer(x,y,"Enemies", oExplosion)
			alarm_set(0,3)
		}
	
		var dis = distance_to_point(oPlayer.x, oPlayer.y) and oRoomLoadManager.door_update_timer <= 0
	
		if dis < 20 and startTimer = false
		{
			startTimer = true
			//sound is played in explosion object for consistency
			instance_create_layer(x,y,"Enemies", oExplosion)
			alarm_set(0,3)
		}
	}
	#endregion


	//-----Face-----
	#region
	if instance_exists(oPlayer) {
		image_xscale = sign(oPlayer.x - x);
	}
	if alert = false
	{
		sprite_index = sGoblinIdle
	}
	else
	{
		sprite_index = sEnemyFollow
	}
	if knockback_time > 0
	{
		sprite_index = sGoblinIdle
	}
	#endregion

	//-----Destroy-----
	#region
	if place_meeting(x,y,oPlayer) and startTimer = false
	{
		startTimer = true
		alarm_set(0,3)
	}
	#endregion


	//-----Face-----
	#region
	if instance_exists(oPlayer) {
		image_xscale = sign(oPlayer.x - x);
	}
	#endregion
}
else
{
	path_end()
	image_speed = 0
}