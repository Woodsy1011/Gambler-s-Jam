//dash effect
for (var i = 0; i < array_length(prev_positions); i++) {
	shader_set(shdColourReplace);
	shader_set_uniform_f_array(_uniColour, colour_to_rgb(c_white));
	draw_sprite_ext(sPlayerIdleChibiVersion, 0, prev_positions[i][0], prev_positions[i][1], prev_positions[i][2], 1, 0, #99FCF9, 0.7 - (max(array_length(prev_positions), 8) - i) * 0.05);
	shader_reset();
	
	if (current_time % 4 == 0 && !do_dash_effect) {
		array_delete(prev_positions, 0, 1);
	}
}

draw_ext(#ED4141);