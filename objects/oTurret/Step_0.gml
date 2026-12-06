enemyDamage()

if instance_exists(oPlayer)
{	
	var hit = collision_line(x,y,oPlayer.x,oPlayer.y, pWall,false,false)
	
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