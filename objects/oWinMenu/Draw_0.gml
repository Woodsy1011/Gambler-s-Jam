var cw = camera_get_view_width(oCameraManager.camera) / 2;
var ch = camera_get_view_height(oCameraManager.camera) / 2;
var cx = round(camera_get_view_x(oCameraManager.camera));
var cy = round(camera_get_view_y(oCameraManager.camera));

draw_sprite_tiled(sGreyBackground,0,0,0)

draw_set_font(global.pixel_font)
draw_set_halign(fa_center)
draw_set_valign(fa_center)
draw_text_transformed(cx + cw,cy + ch - 100,"You WIN!!!",5,5,0)
draw_text_transformed(cx + cw,cy + ch,"Final Score: " + string(global.playerScore),5,5,0)