function damage_enemy(_sid, _damage, _knockForce, _time){
	// damage the target, and return the dead status
	//@arg sid  real  source_id
	//@arg damage  real  how much damage to deal
	//@arg knockForce  real  knockback distance
	//@arg time  real  how long to knockback the target
	
	enemyHealth -= _damage
	if enemyHealth <= 0
	{
		instance_destroy()
	}
	else
	{
		if _knockForce != 0
		{
			path_end()
			//Set knockback distance
			var _dir = point_direction(_sid.x, _sid.y, x, y)
			x_vel += lengthdir_x(_knockForce, _dir)
			y_vel += lengthdir_y(_knockForce, _dir)
			show_debug_message(string("x_vel = {0}, y_vel = {1}", x_vel, y_vel))
			alert = true
			calc_path_delay = _time
			knockback_time = _time
		}
	}
}
