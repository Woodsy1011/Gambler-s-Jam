if global.pause = false
{
x += x_vel
y += y_vel
}
draw_light_radial(c_blue, x - 3, y - 3, 12);

//explode if fireball or player has artefact
if (instance_exists(oPlayer))
{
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
	else
	{
		if check_tile_collision(x, y) || check_door_collision(x, y)
		{
			if destroy = false
			{
				destroy = true
				alarm_set(5,1)
			}
		}
	}
}

if place_meeting(x,y,oEnemyBulky) || place_meeting(x,y,oEnemyGoat) || place_meeting(x,y,oEnemyWizard) || place_meeting(x,y,oEnemyFollow) || place_meeting(x,y,oCrabHead) 
{
	if destroy = false
	{
		destroy = true
		alarm_set(6,5)
	}
}