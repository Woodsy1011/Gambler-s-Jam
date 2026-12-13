if instance_exists(oCrabHead)
{
	if oCrabHead.right_arm_animation = true
	{
		var target_x = oCrabRightPincer.x + 32
		var target_y = oCrabRightPincer.x - 32
		image_angle = point_direction(x, y, target_x, target_y);
	}
	else
	{
		image_angle = 0
		image_xscale = 1
	}
}