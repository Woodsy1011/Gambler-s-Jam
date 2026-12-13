global.songvariant = 1;
if !instance_exists(oPlayer)
{
	instance_create_layer(480, 288, "Player", oPlayer)
}
audio_stop_all();
audio_play_sound(snd_Crabbed_Up_To_Eleven_Loop, 0, true);