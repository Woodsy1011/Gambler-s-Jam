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
	leg_animations_timer++
	leg_animation_run()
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
	leg_animations_timer--
	leg_animation_run()
	x += sprint_x_vel
	y += sprint_y_vel
	limbs_follow()
	if y <= targetY
	{
		returnBack = false
		attackTimer = 0
		leg_animations_timer = 0
		back_to_start = true
		y = ystart
		x = xstart
		cllf.image_angle = 0
		cllm.image_angle = 0
		cllb.image_angle = 0
		crlf.image_angle = 0
		crlm.image_angle = 0
		crlb.image_angle = 0
	}
}
#endregion


//----------Shockwave Attack----------
#region
shockwave_attack_active = false
create_spikes = false
#endregion

//----------Spawn Enemies----------
spawn_enemies_active = false


//----------Pincer Attack----------
pincer_attack_active = false


//----------Animations----------
leg_animations_timer = 0

leg_animation_run = function()
{	
	cllf.image_angle = cos(leg_animations_timer) * 7
	cllm.image_angle = cos(leg_animations_timer + 180) * 7
	cllb.image_angle = cos(leg_animations_timer + 360) * 7
	
	crlf.image_angle = cos(leg_animations_timer) * 7
	crlm.image_angle = cos(leg_animations_timer + 180) * 7
	crlb.image_angle = cos(leg_animations_timer + 360) * 7
}

shockwave_animation_up = false
shockwave_animation_down = false

leg_animation_rotate = function()
{
	if shockwave_animation_up = true
	{
		cllf.image_angle += 1
		cllm.image_angle += 1
		cllb.image_angle += 1
	
		crlf.image_angle -= 1
		crlm.image_angle -= 1
		crlb.image_angle -= 1
	}
	if shockwave_animation_down = true
	{
		cllf.image_angle -= 1
		cllm.image_angle -= 1
		cllb.image_angle -= 1
	
		crlf.image_angle += 1
		crlm.image_angle += 1
		crlb.image_angle += 1
	}
}

right_arm_animation = false
left_arm_animation = false