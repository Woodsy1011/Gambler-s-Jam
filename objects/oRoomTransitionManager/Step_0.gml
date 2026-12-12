if image_index >= 19
{
	room_goto(room_target)
	image_speed = -1
	if player_state = "normal" and instance_exists(oPlayer)
	{
		oPlayer.player_state = states.normal
		oPlayer.image_alpha = 1
		oSword.image_alpha = 1
	}
}
if image_index <= 0 and room = room_target
{
	instance_destroy()
	show_debug_message("Correct destroy")
}