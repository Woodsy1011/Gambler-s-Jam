global.pause = false
resumeButton = noone
mainMenuButton = noone
game_width = oCameraManager.game_width
game_height = oCameraManager.game_height

pauseGame = function()
{
	global.pause = true
	resumeButton = instance_create_layer(game_width/2,game_height/2,"Managers",oButtonResume)
	resumeButton.image_xscale = 17
	resumeButton.image_yscale = 3
	resumeButton.depth = -100
		
	mainMenuButton = instance_create_layer(game_width/2,(game_height/2) + 50,"Managers",oButtonMainMenu)
	mainMenuButton.image_xscale = 17
	mainMenuButton.image_yscale = 3
	mainMenuButton.depth = -100
}

resumeGame = function()
{
	global.pause = false
	if resumeButton != noone
	{
		instance_destroy(resumeButton)
	}
	if mainMenuButton != noone
	{
		instance_destroy(mainMenuButton)
	}
}