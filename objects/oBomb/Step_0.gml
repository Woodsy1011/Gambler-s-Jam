if global.pause = false
{
image_speed = 1
bombTimer++
image_xscale += 0.005
image_yscale += 0.005
if bombTimer >= explodeTime
{
	var _explosion = instance_create_layer(x,y,"Enemies", oExplosion)
	_explosion.image_xscale = explosionSize
	_explosion.image_yscale = explosionSize
	_explosion.sprite_index = sPlayerExplosion
	_explosion.canDamagePlayer = false
	
	instance_destroy()
}
}
else
{
	image_speed = 0
}