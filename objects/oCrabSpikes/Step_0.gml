if global.pause = false
{
	if check_tile_collision(x + x_vel, y) || check_door_collision(x + x_vel, y)
	{
		instance_destroy()
	}
	if check_tile_collision(x, y + y_vel) || check_door_collision(x, y + y_vel)
	{
		instance_destroy()
	}
	x += x_vel
	y += y_vel
}