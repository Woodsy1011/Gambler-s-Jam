event_inherited();
oUpgradesManager.can_select_cards = false
oPlayer.x = 480
oPlayer.y = 288
oPlayer.playerHealth += oPlayer.heal_hearts
var roomTransition = instance_create_layer(0,0,"Managers", oRoomTransitionManager)
if (global.level <= 5) {
	oRoomTransitionManager.room_target = RoomOfRooms
	oRoomTransitionManager.room_target2 = Level
} else {
	oRoomTransitionManager.room_target = CrabRoom;
}
oRoomTransitionManager.player_state = "normal"

instance_destroy()