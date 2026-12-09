if image_index >= 5
{
	instance_destroy()
}

image_xscale *= 1.05
image_yscale *= 1.05

draw_light_radial(#D76C0F, x, y, 40 * image_xscale);
draw_light_radial(#64350B, x, y, 80 * image_xscale);