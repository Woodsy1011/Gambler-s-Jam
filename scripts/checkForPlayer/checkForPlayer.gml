function checkForPlayer(){
	var _dis = distance_to_object(oPlayer)
	
	//Can we start chasing? Or are we already alert and out of attack dis?
	if ((_dis <= alert_dis) or alert) and (_dis > attack_dis)
	{
		//Enemy is now alert
		alert = true
		
		//Should we calc our path?
		if calc_path_timer-- <= 0
		{
			//Reset timer
			calc_path_timer = calc_path_delay
		
			//Can we make a path to the player?
			var _foundPlayer = mp_grid_path(global.mp_grid, path, x, y, oPlayer.x, oPlayer.y, choose(0, 1))
	
			//Start path if we can reach player
			if _foundPlayer
			{
				path_start(path, enemySpeed, path_action_stop, false)	
			}
		}
	}
	else
	{
		//Are we close enough to atack?
		if _dis <= attack_dis
		{
			path_end()
		}
	}
	
	if global.pause || global.hitstop
	{
		path_end()
	}
}