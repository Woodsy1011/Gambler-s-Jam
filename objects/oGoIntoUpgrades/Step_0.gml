if place_meeting(x,y,oPlayer) and transition = false
{
	transition = true
	oPlayer.player_state = states.in_upgrades
	oSword.image_alpha = 0
	var roomTransition = instance_create_layer(0,0,"Managers", oRoomTransitionManager)
	oRoomTransitionManager.room_target = UpgradeRoom
}