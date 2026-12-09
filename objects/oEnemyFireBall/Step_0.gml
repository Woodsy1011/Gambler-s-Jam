if global.pause = false
{

if place_meeting(x,y,oPlayer) && !destroy && chasePlayer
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
		instance_create_layer(x,y,"Enemies", oExplosion, {
			image_xscale : explosionSize,
			image_yscale : explosionSize,
		});
		instance_destroy();
	}
	if place_meeting(x, y, oSwordSlash)
	{
		instance_create_layer(x,y,"Enemies", oExplosion, {
			image_xscale : explosionSize,
			image_yscale : explosionSize,
			canDamagePlayer : false	//don't damage the player cos they parried it
		});
		instance_destroy();
		trigger_hitstop(8);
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

draw_light_radial(c_orange, x - 2, y - 2, 5);
draw_light_radial(#64350B, x - 2, y - 2, 15);