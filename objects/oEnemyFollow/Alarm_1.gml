if global.pause == false && global.hitstop == false
{
	mp_grid_path(oLevelManager.grid, path, x, y, oPlayer.x, oPlayer.y, true)
	path_start(path, enemySpeed, path_action_stop, false)
	
	alarm_set(1, 10)
}