//-----User Inputs-----
#region
var _hinput = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var _vinput = keyboard_check(ord("S")) - keyboard_check(ord("W"));

var _shootInput = mouse_check_button(mb_left)
#endregion

//-----Diagnoal Speed Limit-----
#region
var magnitude = sqrt(sqr(_hinput) + sqr(_vinput)); //get the length of input vector
if (magnitude > 0) {	 //only normalise if a key is being pressed
	_hinput /= magnitude; //normalize inputs
	_vinput /= magnitude;
}
#endregion

//-----X Velocity-----
#region
//accelerate up to move_speed
if (_hinput != 0 && abs(x_vel) < move_speed) {
	x_vel += move_acceleration * _hinput;
	
	//max out speed
	if (abs(x_vel) > move_speed) {
		x_vel = move_speed * sign(x_vel);
	}
	
//decelerate down to 0
} else {
	x_vel -= move_deceleration * sign(x_vel);
	
	//set speed to 0
	if (abs(x_vel) < move_deceleration) {
		x_vel = 0;
	}
}
#endregion

//-----Y Velocity-----
#region
//accelerate up to move_speed
if (_vinput != 0 && abs(y_vel) < move_speed) {
	y_vel += move_acceleration * _vinput;
	
	//max out speed
	if (abs(y_vel) > move_speed) {
		y_vel = move_speed * sign(y_vel);
	}

//decelerate down to 0
} else {
	y_vel -= move_deceleration * sign(y_vel);
	
	//set speed to 0
	if (abs(y_vel) < move_deceleration) {
		y_vel = 0;
	}
}
#endregion

//-----Collision / Movement-----
#region
//X collosion
if !place_meeting(x + x_vel,y,oWall)
{
	x += x_vel;
}
else
{
	while(!place_meeting(x + sign(x_vel),y,oWall))
	{
		x += sign(x_vel)
	}
	x_vel = 0
}

//Y collision
if !place_meeting(x,y + y_vel,oWall)
{
	y += y_vel;
}
else
{
	while(!place_meeting(x,y + sign(y_vel),oWall))
	{
		y += sign(y_vel)
	}
	y_vel = 0
}
#endregion

//-----Shoot-----
#region
if _shootInput != 0 and shootDelay <= 0
{
	var bullet = instance_create_depth(x,y,0,oPlayerBullet)
	bullet.speed = bulletSpeed
	bullet.direction = point_direction(x,y,mouse_x,mouse_y)
	bullet.image_angle = bullet.direction
	
	shootDelay = maxShootDelay
}

if shootDelay > 0 
{
	shootDelay -= 1
}

#endregion