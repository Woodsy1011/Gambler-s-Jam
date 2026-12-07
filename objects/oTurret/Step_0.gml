enemyDamage()

//-----Invulnerability-----
#region
if (invulnerableTimer > 0)
{
	invulnerableTimer -= 1;
}

//When timer is zero make player vulnerable again
invulnerable = invulnerableTimer > 0;
#endregion


if instance_exists(oPlayer)
{	
	var hit = collision_line(x,y,oPlayer.x,oPlayer.y, pWall,false,false)
	
	//fire at player if line of sight
	if hit = noone
	{
		image_angle = point_direction(x,y,oPlayer.x,oPlayer.y)
		
		if shootDelay <= 0
		{
			var bullet = instance_create_depth(x,y,0,oEnemyBullet)
			bullet.speed = bulletSpeed
			bullet.direction = point_direction(x,y,oPlayer.x,oPlayer.y)
			bullet.image_angle = bullet.direction
			
			shootDelay = maxShootDelay
		}
	}
	
	if shootDelay > 0 
	{
		shootDelay -= 1
	}
}