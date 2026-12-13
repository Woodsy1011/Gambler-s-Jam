if instance_exists(oCrabHead)
{
	if oCrabHead.left_arm_animation = true
	{
		image_angle = point_direction(x, y, oCrabLeftPincer.x - 32, oCrabLeftPincer.y - 32) - 180;
	}
	else
	{
		image_angle = 0
	}
}