if global.pause = false and !instance_exists(oGambleManager)
{
	if grow = true
	{
		radiusTimer++
		if radiusTimer >= 60
		{
			shrink = true
			grow = false
		}
	}

	if shrink = true
	{
		radiusTimer--
		if radiusTimer <= 20
		{
			shrink = false
			grow = true
		}
	}
}
draw_light_radial(#c06000, x - 2, y - 7, radiusTimer * 0.5);