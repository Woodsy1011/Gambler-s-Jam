playSound = false;
global.songvariant = 0;
if instance_exists(oPlayer)
{
	instance_destroy(oPlayer)
}
if instance_exists(oSword)
{
	instance_destroy(oSword)
}
global.level = 0.5;
audio_stop_all();
audio_play_sound(sndCrank_Up_That_Menu_Loop, 0, false);