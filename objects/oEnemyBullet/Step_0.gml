if place_meeting(x,y,oWall)
{
	instance_destroy();
}

if place_meeting(x, y, oSwordSlash)
{
	instance_destroy();
	trigger_hitstop(4);
	camera_shake(4, 10, 0.4)
}