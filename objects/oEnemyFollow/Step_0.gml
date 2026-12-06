enemyDamage()

//-----Path Finding-----
#region
path = path_add()

if oLevelManager.grid != undefined and instance_exists(oPlayer)
{
	mp_grid_path(oLevelManager.grid, path, x, y, oPlayer.x, oPlayer.y, true)
}

path_start(path, enemySpeed, path_action_stop, false)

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