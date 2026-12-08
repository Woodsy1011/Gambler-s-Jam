if (!global.pause && !global.hitstop) {
	image_angle += 10
}
if image_angle > 360
{
	instance_destroy()
}

if instance_exists(creator)
{
	x = creator.x
	y = creator.y
}
else
{
	instance_destroy()
}