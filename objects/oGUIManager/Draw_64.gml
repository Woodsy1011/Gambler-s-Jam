//start vignette timer if player loses health
if (instance_exists(oPlayer) && prev_player_health > oPlayer.playerHealth) && !instance_exists(oGambleManager){
	vignette_timer = vignette_timer_max;
}

//draw vignette and decrease timer
if (vignette_timer > 0) {
	vignette_timer--;
	draw_sprite_ext(sHealthVignette, 0, 0, 0, 0.5, 0.5, 0, c_white, vignette_opacity * (vignette_timer / vignette_timer_max));
}

//draw hearts and bars
if (instance_exists(oPlayer)) and global.pause = false and !instance_exists(oGambleManager) and room != UpgradeRoom{
	var _heart_x = 4;
	var _heart_y = 4;
	var _segment_xoff = 53;
	var _segment_yoff = 42;
	
	for (var i = 11; i > 0; i--) {
		draw_sprite(sHeartSegment, oPlayer.playerHealth <= i, _heart_x + _segment_xoff + (22 * i), _heart_y + _segment_yoff);
	}
	for (var j = oPlayer.corruptHearts; j > 0; j--){
		draw_sprite(sHeartSegment, 2, (_heart_x + _segment_xoff + (22 * 11)) - (j*22) + 22, _heart_y + _segment_yoff);
	}
	
	draw_sprite(sHeart, 0, _heart_x, _heart_y);
	
	//debug FPS draw
	//draw_set_font(fSmall)
	//draw_text(80, 20, debug_fps);
	
	//for vignette
	prev_player_health = oPlayer.playerHealth;
}