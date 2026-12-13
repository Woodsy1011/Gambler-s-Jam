event_inherited();

audio_stop_sound(sndCrank_Up_That_Menu)
audio_stop_sound(sndCrank_Up_That_Menu_Loop)
audio_stop_sound(sndRampage_Eleven)
audio_stop_sound(sndRampage_Eleven_Loop)

var roomTransition = instance_create_layer(0,0,"Managers", oRoomTransitionManager)
oRoomTransitionManager.room_target = RoomOfRooms
oRoomTransitionManager.room_target2 = Level