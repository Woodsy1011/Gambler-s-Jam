event_inherited();

//----------Left Arm----------
clp = instance_create_layer(x - 112,y + 16,"Enemies", oCrabLeftPincer)
clpa = instance_create_layer(x - 80,y,"Enemies", oCrabLeftPincerArm)

//----------Right Arm----------
crp = instance_create_layer(x + 112,y + 16,"Enemies", oCrabRightPincer)
crpa = instance_create_layer(x + 80,y,"Enemies", oCrabRightPincerArm)


//----------Body----------
cb = instance_create_layer(x,y - 48,"Enemies", oCrabBody)

//----------Left Legs----------
cllf = instance_create_layer(x - 80,y - 16,"Enemies", oCrabLeftLegFront)
cllm = instance_create_layer(x - 96,y - 48,"Enemies", oCrabLeftLegMiddle)
cllb = instance_create_layer(x - 80,y - 64,"Enemies", oCrabLeftLegBack)

//----------Right Legs----------
crlf = instance_create_layer(x + 80,y - 16,"Enemies", oCrabRightLegFront)
crlm = instance_create_layer(x + 96,y - 48,"Enemies", oCrabRightLegMiddle)
crlb = instance_create_layer(x + 80,y - 64,"Enemies", oCrabRightLegBack)

body_parts = [clp, clpa, crp, crpa, cb, cllf, cllm, cllb, crlf, crlm, crlb]


attackActive = true
attackStart = false
attackTimer = 0

//----------Sprint Attack----------
#region
sprint_attack_active = false
sprint_x_vel = 0;
sprint_y_vel = 0;
stuckRunning = false
returnBack = false
sprintSpeed = 7
pause = false
returnSpeed = 3
targetX = 0
targetY = 0
back_to_start = false


sprint_to_player = function()
{
	x += sprint_x_vel
	y += sprint_y_vel
	limbs_follow()

	if check_tile_collision(x + sprint_x_vel, y) || check_door_collision(x + sprint_x_vel, y)
	{
		pause = true
		stuckRunning = false
		returnBack = true
		targetX = xstart
		targetY = ystart
		var dir = point_direction(x, y, targetX, targetY);
		sprint_x_vel = lengthdir_x(returnSpeed, dir);
		sprint_y_vel = lengthdir_y(returnSpeed, dir);
		camera_shake(16, 20, 1);
		attackTimer = 0
	}
	
	if check_tile_collision(x, y + sprint_y_vel) || check_door_collision(x, y + sprint_y_vel)
	{
		pause = true
		stuckRunning = false
		returnBack = true
		targetX = xstart
		targetY = ystart
		var dir = point_direction(x, y, targetX, targetY);
		sprint_x_vel = lengthdir_x(returnSpeed, dir);
		sprint_y_vel = lengthdir_y(returnSpeed, dir);
		camera_shake(16, 20, 1);
		attackTimer = 0
	}
}

limbs_follow = function()
{
	for(var i = 0;i < array_length(body_parts); i++)
	{
		body_parts[i].x = x + (body_parts[i].xstart-xstart)
		body_parts[i].y = y + (body_parts[i].ystart-ystart)
	}
}

return_back = function()
{
	x += sprint_x_vel
	y += sprint_y_vel
	limbs_follow()
	if y <= targetY
	{
		returnBack = false
		attackTimer = 0
		back_to_start = true
		y = ystart
		x = xstart
	}
}
#endregion


//----------Shockwave Attack----------
shockwave_attack_active = false
create_spikes = false


//----------Spawn Enemies----------
spawn_enemies_active = false


//----------Pincer Attack----------
pincer_attack_active = false
