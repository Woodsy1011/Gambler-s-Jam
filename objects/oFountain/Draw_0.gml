//draw_self();
if drawText = true and !instance_exists(oGambleManager)
{
	draw_set_font(fSmall)
	draw_set_halign(fa_center)
	draw_text(oPlayer.x, oPlayer.y - 32, "CLEANSE CURSE - PRESS E");
}