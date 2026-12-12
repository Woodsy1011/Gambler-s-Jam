if place_meeting(x,y,oPlayer)
{
	oPlayer.player_state = states.in_upgrades
	oSword.image_alpha = 0
	room_goto(UpgradeRoom)
}