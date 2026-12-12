if global.pause = false
{
x += x_vel
y += y_vel
}
draw_light_radial(c_blue, x - 3, y - 3, 12);

//explode if fireball or player has artefact
if (sprite_index = sEnemyFireBall || oPlayer.artefacts.bulletsExplode.enabled)
{
	if check_tile_collision(x, y) || check_door_collision(x, y)
	{
		var _explosion = instance_create_layer(x,y,"Enemies", oExplosion)
		if (oPlayer.artefacts.bulletsExplode.enabled) {
			_explosion.image_xscale = explosionSize * oPlayer.artefacts.bulletsExplode.explosionRadius[oPlayer.artefacts.bulletsExplode.tier - 1];
			_explosion.image_yscale = explosionSize * oPlayer.artefacts.bulletsExplode.explosionRadius[oPlayer.artefacts.bulletsExplode.tier - 1];
		} else {
			_explosion.image_xscale = explosionSize;
			_explosion.image_yscale = explosionSize;
		}
		_explosion.sprite_index = sPlayerExplosion
		_explosion.canDamagePlayer = false
		instance_destroy();
	}
}

//destroy if not
if oPlayer.artefacts.bulletsExplode.enabled = false
{
	if check_tile_collision(x, y) || check_door_collision(x + x_vel, y)
	{
		audio_play_sound(BulletDestroyed,0,false,1,0,choose(0.9,1,1.1,1.2))
		instance_destroy()
	}
}