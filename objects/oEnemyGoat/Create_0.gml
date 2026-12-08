event_inherited()
enemyPathVariables()
attack_dis = 18
attackDistance = 100

startTimer = false

invulnerable = false
invulnerableTimer = 0
invulnerableTimerMax = 10

x_vel = 0;
y_vel = 0;

sprint_x_vel = 0;
sprint_y_vel = 0;

attackStart = false

sprintSpeed = 6
targetX = 0
targetY = 0
stuckRunning = false

sprintToPlayer = function()
{
	x += sprint_x_vel
	y += sprint_y_vel

	if place_meeting(x + sprint_x_vel,y,pWall)
	{
		stuckRunning = false
		alarm_set(2,30)
	}
	
	if place_meeting(x,y + sprint_y_vel,pWall)
	{
		stuckRunning = false
		alarm_set(2,30)
	}
}