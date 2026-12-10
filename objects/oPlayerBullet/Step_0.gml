if global.pause = false
{
if place_meeting(x,y,oWall)
{
	instance_destroy()
}
x += x_vel
y += y_vel
}
draw_light_radial(c_blue, x - 3, y - 3, 12);

if sprite_index = sEnemyFireBall
{
	if place_meeting(x,y,pWall)
	{
		instance_create_layer(x,y,"Enemies", oExplosion, {
			image_xscale : explosionSize,
			image_yscale : explosionSize,
		});
		instance_destroy();
	}
}