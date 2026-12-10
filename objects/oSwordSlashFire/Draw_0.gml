if (!global.pause && !global.hitstop) {
	image_angle = point_direction(x, y, mouse_x, mouse_y) - 90;
}
draw_self();