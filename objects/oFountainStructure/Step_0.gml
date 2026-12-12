if global.pause = false and squash = true
{
	if !instance_exists(oGambleManager)
	{
		squashTimer++
		image_xscale = lerp(image_xscale, squash_x, 0.2);
		image_yscale = lerp(image_yscale, squash_y, 0.2);
		image_angle = lerp(image_angle, squash_angle, 0.2);

		if squashTimer >= 0
		{
			squash_x = 1.05;
			squash_y = 0.95;
			squash_angle = 0
		}
		if squashTimer >= squashTime
		{
			squash_x = 0.95;
			squash_y = 1.05;
			squash_angle = 2
		}
		if squashTimer >= squashTime * 2
		{
			squash_x = 1.05;
			squash_y = 0.95;
			squash_angle = 0
		}
		if squashTimer >= squashTime * 3
		{
			squash_x = 0.95;
			squash_y = 1.05;
			squash_angle = -2
		}
		if squashTimer >= squashTime * 4
		{
			squashTimer = 0
		}
	}
	else
	{
		image_xscale = lerp(image_xscale, squash_x, 0.2);
		image_yscale = lerp(image_yscale, squash_y, 0.2);
		image_angle = lerp(image_angle, squash_angle, 0.2);
		squash_x = 1
		squash_y = 1
		squash_angle = 0
	}
}