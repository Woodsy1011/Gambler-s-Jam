if global.pause = false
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
	path_end()
	//Set knockback distance
	var _dir = point_direction(x, y, oPlayer.x, oPlayer.y)
	x_vel += lengthdir_x(5, _dir)
	y_vel += lengthdir_y(5, _dir)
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