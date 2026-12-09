event_inherited();

if instance_exists(oPlayer)
{
	target_x = oPlayer.x
	target_y = oPlayer.y
}

creator = noone
position_offset = 0
angleSpeed = 0.1
destroy = false
chasePlayer = false
fire_x_vel = 0 
fire_y_vel = 0 
fireSpeed = 10
explosionSize = 0.8;

dir = point_direction(x, y, target_x, target_y);
fire_x_vel = lengthdir_x(fireSpeed, dir);
fire_y_vel = lengthdir_y(fireSpeed, dir);