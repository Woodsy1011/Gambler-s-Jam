var _interactInput = keyboard_check_pressed(ord("E"))

if _interactInput > 0
{
	if shopActive = false
	{
		shopActive = true
		oPlayer.state = oPlayer.ShopState
	}
	else
	{
		shopActive = false
		oPlayer.state = oPlayer.NormalState
	}
}