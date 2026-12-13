var cw = camera_get_view_width(oCameraManager.camera) / 2;	//adds a little buffer round the edges
var ch = camera_get_view_height(oCameraManager.camera) / 2;

draw_sprite_tiled(sGreyBackground,0,0,0)
draw_set_font(global.pixel_font)
draw_set_halign(fa_center)
draw_set_valign(fa_center)
draw_text_transformed(cw,ch,"Final Score: " + string(global.playerScore),5,5,0)