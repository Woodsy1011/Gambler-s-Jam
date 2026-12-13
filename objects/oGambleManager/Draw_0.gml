draw_sprite_tiled(sGreyBackground,0,0,0)

if selectPowers = false
{
	var cw = camera_get_view_width(oCameraManager.camera) / 2;
	var ch = camera_get_view_height(oCameraManager.camera) / 2;
	
	draw_set_font(global.pixel_font)
	draw_set_halign(fa_center)
	draw_set_valign(fa_center)
	draw_text(cw, ch - 50, "Heart Slots: " + string(heartsGambled));
	
	draw_set_font(global.pixel_font)
	draw_set_halign(fa_center)
	draw_set_valign(fa_center)
	draw_text_transformed(cw, ch - 100, "Gamble your heart slots for\na mystery prize!",3,3,0);
	draw_set_halign(fa_left)
}