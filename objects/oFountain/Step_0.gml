if global.pause = false
{
if place_meeting(x,y,oPlayer) and oPlayer.corruptHearts > 0
{
	var _interactInput = keyboard_check_pressed(ord("E"))
	drawText = true

	if _interactInput > 0
	{
		oPlayer.corruptHearts -= 1
		oPlayer.playerHealthMax += 1
	}
}
else
{
	drawText = false
}
}