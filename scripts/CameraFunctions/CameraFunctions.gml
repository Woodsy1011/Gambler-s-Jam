function camera_shake(_strength, _duration, _fade) {
	if (_strength >= oCameraManager.shake_strength) {
		oCameraManager.do_shake			= true;
		oCameraManager.shake_strength	= _strength;	//initial strength
		oCameraManager.shake_duration	= _duration;	//how long to last
		oCameraManager.shake_fade		= _fade;		//how much to decrease each frame
	}
}

function camera_push(_strength, _direction, _fade) {
	oCameraManager.do_push = true;
	
	//vector of how far to push (offset) camera each frame
	oCameraManager.push_strength_x += lengthdir_x(_strength, _direction);
	oCameraManager.push_strength_y += lengthdir_y(_strength, _direction);
	
	var cam_x = camera_get_view_x(oCameraManager.camera);
	var cam_y = camera_get_view_y(oCameraManager.camera);
	var cam_direction = point_direction(cam_x, cam_y, cam_x + oCameraManager.push_strength_x, cam_y + oCameraManager.push_strength_y)
	
	//vectors of how much to decrease push strength each frame
	//uses cam direction so it always returns to centre on the player when strength vectors are 0
	oCameraManager.push_fade_x = lengthdir_x(_fade, cam_direction);
	oCameraManager.push_fade_y = lengthdir_y(_fade, cam_direction);
}

function trigger_hitstop(_duration) {
	//trigger hitstop for however many frames
	global.hitstop = true;
	oHitstopManager.hitstop_timer = _duration;
	oHitstopManager.hitstop_timer_max = _duration;
}