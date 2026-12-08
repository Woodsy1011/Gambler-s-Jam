function colour_to_rgb(_colour) {
	var r = color_get_red(_colour) / 255;
	var g = color_get_green(_colour) / 255;
	var b = color_get_blue(_colour) / 255;
	var a = draw_get_alpha();
	return [r, g, b, a];
}