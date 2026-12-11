var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

show_debug_message(string("{0}, {1}", _mx, _my))

var _w = sprite_get_width(sprite_index);
var _h = sprite_get_height(sprite_index);

if (point_in_rectangle(_mx, _my, x-_w/2, y-_h/2, x+_w/2, y+_h/2)) {
	if (image_xscale < hover_size) {
		image_xscale += hover_size_inc;
		image_yscale += hover_size_inc;
	}
} else if (image_xscale > 1) {
	image_xscale -= hover_size_inc;
	image_yscale -= hover_size_inc;
}