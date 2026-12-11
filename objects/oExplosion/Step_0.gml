if image_index >= 5
{
	instance_destroy()
}

if sprite_index = sExplosion
{
	draw_light_radial(#D76C0F, x, y, 40 * image_xscale);
	draw_light_radial(#64350B, x, y, 80 * image_xscale);
}

if sprite_index = sPlayerExplosion
{
	draw_light_radial(c_blue, x, y, 20 * image_xscale);
	draw_light_radial(c_aqua, x, y, 40 * image_xscale);
}

if global.pause = false
{
	image_speed = 1
	image_xscale *= 1.05
	image_yscale *= 1.05
}
else
{
	image_speed = 0
}