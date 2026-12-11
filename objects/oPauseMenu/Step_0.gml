var _pauseInput = keyboard_check_pressed(ord("P")) || keyboard_check_pressed(vk_escape);

if _pauseInput > 0 and !instance_exists(oGambleManager)
{
	if global.pause = false
	{
		pauseGame()
	}
	else
	{
		resumeGame()
	}
}