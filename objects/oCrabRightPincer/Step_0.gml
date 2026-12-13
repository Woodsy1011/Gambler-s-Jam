if global.pause = false
{
if point_distance(x, y, xstart, ystart) >= max_distance
{
	return_back = true
	return_dir = point_direction(x, y, xstart, ystart)
    x_vel = lengthdir_x(return_speed, return_dir);
    y_vel = lengthdir_y(return_speed, return_dir);
}
if y <= ystart and return_back = true
{
	x_vel = 0
	y_vel = 0
	return_back = false
	instance_destroy(oPincerHitBoxRight)
	x = xstart
	y = ystart
	oCrabHead.right_arm_animation = false
}
if instance_exists(oCrabHead)
{
	if oCrabHead.pincer_attack_active = true
	{
		x += x_vel
		y += y_vel
	}
}
}