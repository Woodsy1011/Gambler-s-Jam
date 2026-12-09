if global.pause = false
{

if place_meeting(x,y,oPlayer) and destroy = false
{
	destroy = true
	alarm_set(2,1)
}

if chasePlayer = true
{
	x += fire_x_vel
	y += fire_y_vel
	if place_meeting(x,y,pWall)
	{
		instance_destroy()
	}
	if place_meeting(x, y, oSwordSlash)
	{
		instance_destroy();
		trigger_hitstop(4);
		camera_shake(4, 10, 0.4)
	}
}
else
{
	if instance_exists(creator)
	{
		x = creator.x + (12 * cos((creator.fireBallTimer + position_offset)*angleSpeed))
		y = creator.y + (12 * sin((creator.fireBallTimer + position_offset)*angleSpeed))
	}
	else
	{
		instance_destroy()
	}
}
}