draw_light_rect_grad(#FF5F15, x, y + 16, x + sprite_width, y + sprite_height + 40, "down")

if (place_meeting(x, y, oPlayer) && transition == false)
{
	oPlayer.corruptHearts = 0
	oPlayer.playerHealthMax = 12
	transition = true
	oPlayer.player_state = states.in_upgrades
	oSword.image_alpha = 0
	var roomTransition = instance_create_layer(0,0,"Managers", oRoomTransitionManager)
	oRoomTransitionManager.room_target = UpgradeRoom
}