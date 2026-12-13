//resolution (game resolution is scaled to be similar to this)
#macro RES_W 960
#macro RES_H 540
#macro RES_SCALE 2

#macro CAM_SMOOTH 0.1

//actual game resolution
game_width = RES_W;
game_height = RES_H;
prev_game_width = RES_W;
prev_game_height = RES_H;

//enable views
view_enabled = true;
view_visible[0] = true;


//create camera
zoom = 1;
camera = camera_create_view(0, 0, RES_W / zoom, RES_H / zoom);

view_set_camera(0, camera);


//resize window & application surface
window_set_size(RES_W, RES_H);
surface_resize(application_surface, RES_W * RES_SCALE, RES_H * RES_SCALE);

display_set_gui_size(RES_W, RES_H);

fullscreen = true;
window_enable_borderless_fullscreen(fullscreen);
window_set_fullscreen(fullscreen);

window_set_min_width(640);
window_set_min_height(360);

//set AA to 0 and turn on vsync
display_reset(0, true);


//center window
var _display_width = display_get_width();
var _display_height = display_get_height();
var _window_width = RES_W * 2;
var _window_height = RES_H * 2;

window_set_position(_display_width / 2 - _window_width / 2, _display_height / 2 - _window_height / 2);


//center camera
if (instance_exists(oPlayer)) {
	room_centre_x = oPlayer.x;
	room_centre_y = oPlayer.y - 150;
	
	var _target_x = room_centre_x - camera_get_view_width(camera) / 2;
	var _target_y = room_centre_y - camera_get_view_height(camera) / 2;
	
	camera_set_view_pos(camera, _target_x, _target_y);
}


//screen shake (not added yet, will do)
do_shake = false;
shake_strength = 0;
shake_duration = 0;
shake_fade = 0;

//screen push (also not added)
do_push = false;
push_strength_x = 0;
push_strength_y = 0;
push_fade_x = 0;
push_fade_y = 0;


//mini room centers
tile_size = 32;
r_width = 30;	//size of a mini room
r_height = 17;

x_buffer = 2;	//space between mini rooms
y_buffer = 2;