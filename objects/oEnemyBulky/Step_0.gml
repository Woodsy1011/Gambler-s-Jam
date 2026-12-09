if global.pause == false && global.hitstop == false
{
	checkForPlayer()
	enemyDamage()
	knockbackMovement()
	enemyAttack()
	
	//-----Attack-----
	#region
	if attackActive = true and attackStart = false
	{
		attackStart = true
		var hammer = instance_create_depth(x,y,0,oEnemyBulkyHammer)
		hammer.creator = id
		alarm_set(2,40)
	}
	#endregion
	
	
	//-----Invulnerability-----
	#region
	if (invulnerableTimer > 0)
	{
		invulnerableTimer -= 1;
	}
	
	//When timer is zero make player vulnerable again
	invulnerable = invulnerableTimer > 0;
	#endregion
	
	
	//-----Face-----
	#region
	if instance_exists(oPlayer) {
		image_xscale = sign(oPlayer.x - x);
	}
	#endregion


	//-----Invulnerability-----
	#region
	if (invulnerableTimer > 0)
	{
		invulnerableTimer -= 1;
	}

	//When timer is zero make player vulnerable again
	invulnerable = invulnerableTimer > 0;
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
}