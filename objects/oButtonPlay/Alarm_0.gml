event_inherited();

audio_stop_all();

var roomTransition = instance_create_layer(0,0,"Managers", oRoomTransitionManager)
oRoomTransitionManager.room_target = RoomOfRooms
oRoomTransitionManager.room_target2 = Level