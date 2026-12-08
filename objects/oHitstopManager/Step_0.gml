//basically pauses the game for hitstop_timer, so for like 10 frames
//this solution kinda sucks, might have to rework

if (hitstop_timer > 0) {
	global.hitstop = true;
	hitstop_timer--;
} else {
	global.hitstop = false;
}