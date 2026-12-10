event_inherited()
enemyPathVariables()
attack_dis = 18
attackDistance = 250

startTimer = false

x_vel = 0;
y_vel = 0;

sprint_x_vel = 0;
sprint_y_vel = 0;

attackStart = false

sprintSpeed = 8
targetX = 0
targetY = 0
stuckRunning = false

sprintToPlayer = function()
{
	x += sprint_x_vel
	y += sprint_y_vel

	if check_tile_collision(x + sprint_x_vel, y)
	{
		stuckRunning = false
		alarm_set(2,30)
	}
	
	if check_tile_collision(x, y + sprint_y_vel)
	{
		stuckRunning = false
		alarm_set(2,30)
	}
}