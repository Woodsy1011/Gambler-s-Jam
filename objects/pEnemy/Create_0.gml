enemyHealth = 1

enemyDamage = function()
{
	if place_meeting(x,y,oPlayerBullet)
	{
		var bullet = instance_place(x, y, oPlayerBullet)
		if (bullet != -1)
		{ 
			instance_destroy(bullet) 
		}
		enemyHealth -= 1
	}
	
	if enemyHealth <= 0
	{
		instance_destroy()
	}
}