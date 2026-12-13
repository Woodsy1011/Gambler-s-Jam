depth = -10000;

surf_light_1 = -1;
surf_light_2 = -1;
surf_dark = -1

surf_ellipse_corner = -1;
ellipse_corner_size = 256;

lights_to_draw = [];

if (room == UpgradeRoom) {
	scene_brightness = 1;
} else {
	if (global.level <= 2) {
		scene_brightness = 1;
	} else if (global.level == 3) {
		scene_brightness = 0.7;
	} else if (global.level == 4) {
		scene_brightness = 0.6;
	} else {
		scene_brightness = 0.5;
	}
}