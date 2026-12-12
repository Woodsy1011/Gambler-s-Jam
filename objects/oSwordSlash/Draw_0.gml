if (!global.pause && !global.hitstop) {
	image_angle = point_direction(x, y, mouse_x, mouse_y) - 90 + sword.angle_offset;
}
//draw_self();
draw_sprite_ext(sPlayerSwordSlash,0,x,y,-sign(sword.target_side),1,image_angle,c_white,1)