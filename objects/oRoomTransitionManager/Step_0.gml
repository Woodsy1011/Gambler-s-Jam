if (room_target2 == noone) {
	room_target2 = room_target
}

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
if image_index <= 1 and (room = room_target || room == room_target2)
{
	if (room == UpgradeRoom) {
		instance_destroy(oRoomLoadManager)
	}
	instance_destroy()
}