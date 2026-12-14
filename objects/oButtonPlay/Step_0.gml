if !audio_is_playing(sndCrank_Up_That_Menu_Loop)
{
	audio_stop_all()
	audio_play_sound(sndCrank_Up_That_Menu_Loop,0,false)
}