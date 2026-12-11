draw_sprite_tiled(sGreyBackground,0,0,0)

if selectPowers = false
{
	draw_set_font(fSmall)
	draw_set_halign(fa_center)
	draw_text(game_width/2, game_height/2 + 40, heartsGambled);
	draw_set_halign(fa_left)
}