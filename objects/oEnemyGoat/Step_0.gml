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

//-----deceleration from knockback-----
#region
//decelerate on X
x_vel -= deceleration * sign(x_vel);

if (abs(x_vel) < deceleration) {
	x_vel = 0;
}


//decelerate on Y
y_vel -= deceleration * sign(y_vel);

if (abs(y_vel) < deceleration) {
	y_vel = 0;
}
#endregion


//-----Collision / Movement (only from knockback)-----
#region
//X collision
if (!place_meeting(x + x_vel, y, pWall)) {
	x += x_vel;
} else {
	while (!place_meeting(x + sign(x_vel), y, pWall)) {
		x += sign(x_vel)
	}
	x_vel = 0;
}

//Y collision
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