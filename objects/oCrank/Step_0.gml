var left_input = keyboard_check_pressed(vk_left)
var right_input = keyboard_check_pressed(vk_right)

if right_input > 0
{
	if image_angle > -352
	{
		image_angle = image_angle - 32
		gambleHearts += 1
	}
}

if left_input > 0
{
	if image_angle < 0
	{
		image_angle = image_angle + 32
		gambleHearts -= 1
	}
}

if gambleHearts = 0
{
	image_index = 1
}
else
{
	image_index = 0
}