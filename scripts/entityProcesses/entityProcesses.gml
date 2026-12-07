function damage_enemy(_sid, _damage, _time, _isPath, _knockDis){
	// damage the target, and return the dead status
	//@arg sid  real  source_id
	//@arg damage  real  how much damage to deal
	//@arg time  real  how long to knockback the target
	//@arg path  bool  does it follow a path
	//@arg knockDis  real  knockback distance
	
	enemyHealth -= _damage
	if enemyHealth <= 0
	{
		instance_destroy()
	}
	else
	{
		if _path = true
		{
			path_end()
			//Set knockback distance
			var _dir = point_direction(_sid.x, _sid.y, x, y)
			x_vel += lengthdir_x(_knockDis, _dir)
			y_vel += lengthdir_y(_knockDis, _dir)
			calc_path_delay = _time
			alert = true
			knockback_time = _time
		}
	}

}
