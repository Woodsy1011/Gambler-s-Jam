//user inputs
var _hinput = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var _vinput = keyboard_check(ord("S")) - keyboard_check(ord("W"));


//x velocity stuff
//accelerate up to move_speed
//(yes ik this all looks unnecessarily complicated but it makes the gameplay snappy and responsive. trust)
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

//y velocity stuff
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


//move
x += x_vel;
y += y_vel;