if (!variable_global_exists("level")) {
	global.level = 1;
} else {
	global.level += 0.5;	//look idk why this works please just trust me
}
global.level = 4

pre_generated = false;
perform_extra_code = true;
//loaded = true;
//perform_extra_code = false;
//target_door_open = true;
audio_stop_all();
if (global.level == 1 || global.level == 3) {
	audio_play_sound(sndRampage_Eleven_Loop, 0, true);
} else if (global.level == 2 || global.level == 4) {
	audio_play_sound(snd_Spend_Your_Heart_Loop, 0, true);
} else if (global.level == 5) {
	audio_play_sound(snd_Crabbed_Up_To_Eleven_Loop, 0, true);
}