if global.pause = false
{
if check_tile_collision(x, y)
{
	instance_destroy()
}
x += x_vel
y += y_vel
}
draw_light_radial(c_blue, x - 3, y - 3, 12);

if sprite_index = sEnemyFireBall
{
	if check_tile_collision(x, y)
	{
		var _explosion = instance_create_layer(x,y,"Enemies", oExplosion)
		_explosion.image_xscale = explosionSize
		_explosion.image_yscale = explosionSize
		_explosion.sprite_index = sPlayerExplosion
		_explosion.canDamagePlayer = false
		instance_destroy();
	}
}

if instance_exists(oPlayer)
{
	if oPlayer.powerBulletsExplode = true
	{
		if place_meeting(x,y,pWall)
		{
			var _explosion = instance_create_layer(x,y,"Enemies", oExplosion)
			
			_explosion.image_xscale = explosionSize
			_explosion.image_yscale = explosionSize
			_explosion.sprite_index = sPlayerExplosion
			_explosion.canDamagePlayer = false
			instance_destroy();
		}
	}
}