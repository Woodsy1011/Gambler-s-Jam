draw_sprite_tiled(sGreyBackground,0,0,0)

if selectPowers = false
{
	draw_set_font(global.pixel_font)
	draw_set_halign(fa_center)
	draw_set_valign(fa_center)
	draw_text(game_width/2, game_height/2, "Heart Slots: " + string(heartsGambled));
	
	draw_set_font(global.pixel_font)
	draw_set_halign(fa_center)
	draw_set_valign(fa_center)
	draw_text_transformed(game_width/2, game_height/2 - 50, "Gamble your heart slots for\na mystery prize!",3,3,0);
	draw_set_halign(fa_left)
}