if global.pause = false
{
checkForPlayer()
enemyDamage()
enemyAttack()
knockbackMovement()

//-----Attack-----
#region
if instance_exists(oPlayer)
{
	var hit = line_check_tile_collision(x, y, oPlayer.x, oPlayer.y)

	if hit == false
	{
		if attackActive = true and attackStart = false
		{
			targetX = oPlayer.x
			targetY = oPlayer.y
			var dir = point_direction(x, y, targetX, targetY);
			attackStart = true
			sprint_x_vel = lengthdir_x(sprintSpeed, dir);
			sprint_y_vel = lengthdir_y(sprintSpeed, dir);
			stuckRunning = true
		}
	}
}

if x_vel != 0 || y_vel != 0
{
	sprint_x_vel = 0
	sprint_y_vel = 0
}

//gets stuck sometimes. gets stuck
if (check_tile_collision(x, y)) {
//	oRoomLoadManager.enemies_in_room--;
//	instance_destroy();
}

if stuckRunning = true
{
	path_end()
	sprintToPlayer()
	if knockback_time > 0
	{
		stuckRunning = false
		alarm_set(2,30)
	}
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
if instance_exists(oPlayer) and stuckRunning = false
{
	image_xscale = sign(oPlayer.x - x);
}
#endregion


}
else
{
	path_end()
}