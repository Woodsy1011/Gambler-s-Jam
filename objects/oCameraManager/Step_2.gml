///@desc camera movement
//get current camera position
var _cam_x = camera_get_view_x(camera);
var _cam_y = camera_get_view_y(camera);
var _cam_w = camera_get_view_width(camera);
var _cam_h = camera_get_view_height(camera);

//center camera
room_centre_x = room_width / 2;
room_centre_y = room_height / 2;

var _target_x = room_centre_x + push_strength_x - _cam_w / 2;
var _target_y = room_centre_y + push_strength_y - _cam_h / 2;

_cam_x = lerp(_cam_x, _target_x, CAM_SMOOTH);
_cam_y = lerp(_cam_y, _target_y, CAM_SMOOTH);


//camera shake
if (do_shake && !global.hitstop) {
	shake_strength -= (shake_strength > 0) ? shake_fade : 0;
	shake_duration--;
	
	_cam_x += random_range(shake_strength / 2, -shake_strength / 2);
	_cam_y += random_range(shake_strength / 2, -shake_strength / 2);
	
	if (shake_duration <= 0) {
		do_shake = false;
		shake_strength = 0;
	}
}

//camera push
if (do_push && !global.hitstop) {
	push_strength_x -= push_fade_x;
	push_strength_y -= push_fade_y;
	
	if (abs(push_strength_x) < abs(push_fade_x) || abs(push_strength_y) < abs(push_fade_y)) {
		do_push = false;
		push_strength_x = 0;
		push_strength_y = 0;
		push_fade_x = 0;
		push_fade_y = 0;
	}
}


//apply all of that
var _shift_x = _cam_x - (lerp(_cam_w, game_width / zoom, 0.08) - _cam_w) * 0.5;
var _shift_y = _cam_y - (lerp(_cam_h, game_height / zoom, 0.08) - _cam_h) * 0.5;

camera_set_view_pos(camera, _shift_x, _shift_y);
camera_set_view_size(camera, lerp(_cam_w, game_width / zoom, 0.08), lerp(_cam_h, game_height / zoom, 0.08));

//check at start of next frame to see if camera needs resizing to fit window
prev_game_width = window_get_width();
prev_game_height = window_get_height();