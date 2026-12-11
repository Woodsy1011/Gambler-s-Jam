var _interactInput = keyboard_check_pressed(ord("E"))

if _interactInput > 0
{
	if shopActive = false
	{
		shopActive = true
		oPlayer.player_state = states.in_shop;
		instance_create_layer(x,y,"Managers",oGambleManager)
	}
	else
	{
		shopActive = false
		oPlayer.player_state = states.normal;
		instance_destroy(oGambleManager)
		instance_destroy(oButtonGamble)
		instance_destroy(oCrank)
	}
}