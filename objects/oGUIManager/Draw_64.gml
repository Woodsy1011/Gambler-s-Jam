if (instance_exists(oPlayer)) {
	var _heart_x = 4;
	var _heart_y = 4;
	var _segment_xoff = 75;
	var _segment_yoff = 42;
	
	for (var i = 10; i >= 0; i--) {
		draw_sprite(sHeartSegment, oPlayer.playerHealth < i, _heart_x + _segment_xoff + (22 * i), _heart_y + _segment_yoff);
	}
	
	draw_sprite(sHeart, 0, _heart_x, _heart_y);
}