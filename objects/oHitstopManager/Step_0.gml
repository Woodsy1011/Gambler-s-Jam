//basically pauses the game for hitstop_duration, so for like 10 frames
//this solution kinda sucks, might have to rework

if (hitstop) {
	hitstop = false;
	game_set_speed(60 / hitstop_duration, gamespeed_fps);
} else {
	if (game_get_speed(gamespeed_fps) != default_speed) {
		game_set_speed(default_speed, gamespeed_fps);
	}
}