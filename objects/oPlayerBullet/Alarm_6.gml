if sprite_index = sEnemyFireBall || oPlayer.artefacts.bulletsExplode.enabled
{
	var _explosion = instance_create_layer(x,y,"Enemies", oExplosion)
	if (oPlayer.artefacts.bulletsExplode.enabled)
	{
		_explosion.image_xscale = explosionSize * oPlayer.artefacts.bulletsExplode.explosionRadius[oPlayer.artefacts.bulletsExplode.tier - 1];
		_explosion.image_yscale = explosionSize * oPlayer.artefacts.bulletsExplode.explosionRadius[oPlayer.artefacts.bulletsExplode.tier - 1];
	}
	else
	{
		_explosion.image_xscale = explosionSize;
		_explosion.image_yscale = explosionSize;
	}
	_explosion.sprite_index = sPlayerExplosion
	_explosion.canDamagePlayer = false
	instance_destroy();
}
else
{
	instance_destroy()
}
