if global.pause == false && global.hitstop == false
{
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

x += lengthdir_x(bulletSpeed, dir);
y += lengthdir_y(bulletSpeed, dir);

}

//draw_light_radial(c_red, x, y - 1, 8);
//draw_light_radial(#7E0303, x, y, 16);