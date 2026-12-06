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
if instance_exists(oPlayer)
{
	var distance = oPlayer.x - x
	if sign(distance) > 0
	{
		image_xscale = 1
	}
	else
	{
		image_xscale = -1
	}
}
#endregion

//-----Prevent Clustering-----
#region
if place_meeting(x,y,oEnemyFollow)
{
	var enemy = instance_place(x, y, oEnemyFollow)
	
}

#endregion