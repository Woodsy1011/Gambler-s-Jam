if global.pause = false
{
enemyDamage()

//-----Path Finding-----
#region
path = path_add()

if oLevelManager.grid != undefined and instance_exists(oPlayer)
{
	if alarm[1] = -1
	{
		alarm[1] = 1
	}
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


//-----Prevent Clustering-----
#region

#endregion

}