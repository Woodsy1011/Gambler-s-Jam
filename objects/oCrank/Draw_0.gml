draw_self();

var cw = camera_get_view_width(oCameraManager.camera) / 2;
var ch = camera_get_view_height(oCameraManager.camera) / 2;
var t1 = camera_get_view_x(oCameraManager.camera)
var t2 = camera_get_view_y(oCameraManager.camera)

draw_set_font(global.pixel_font)
draw_set_halign(fa_center)
draw_set_valign(fa_center)
draw_text(cw + t1, ch - 40 + t2, "Heart Slots: " + string(oGambleManager.heartsGambled));
	
draw_set_font(global.pixel_font)
draw_set_halign(fa_center)
draw_set_valign(fa_center)
draw_text_transformed(cw + t1, ch - 100 + t2, "Gamble your heart slots for\na mystery prize!",3,3,0);
draw_set_halign(fa_left)