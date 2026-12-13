///@desc camera movement
//get current camera position
var _cam_x = camera_get_view_x(camera);
var _cam_y = camera_get_view_y(camera);
var _cam_w = camera_get_view_width(camera);
var _cam_h = camera_get_view_height(camera);


//center camera on room
if (room == MainMenu || room == UpgradeRoom) {
	room_centre_x = room_width / 2;
	room_centre_y = room_height / 2;
} else {
	room_centre_x = _cam_x + _cam_w / 2;
	room_centre_y = _cam_y + _cam_h / 2;
}

//figure out which room the player is closest to
if (instance_exists(oPlayer) && instance_exists(oRoomLoadManager) && room == Level) {
    var _player_dist = 1000000;
    var _coords = [0, 0]
    var _x, _y, _pdist;
    for (var i = 0; i < array_length(oRoomLoadManager.room_positions); i++) {
        for (var j = 0; j < array_length(oRoomLoadManager.room_positions[i]); j++) {
            _x = oRoomLoadManager.room_positions[i][j][0];
            _y = oRoomLoadManager.room_positions[i][j][1];
            _pdist = point_distance(_x, _y, oPlayer.x, oPlayer.y);
            
            if (_pdist < _player_dist) {
                _player_dist = _pdist;
                _coords = [i, j];
            }
        }
    }
    
	if (variable_instance_exists(oRoomLoadManager, "player_room_coords") && current_time >= 50) {
	    room_centre_x = oRoomLoadManager.room_positions[oRoomLoadManager.player_room_coords[0]][oRoomLoadManager.player_room_coords[1]][0];
	    room_centre_y = oRoomLoadManager.room_positions[oRoomLoadManager.player_room_coords[0]][oRoomLoadManager.player_room_coords[1]][1];
	}
}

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