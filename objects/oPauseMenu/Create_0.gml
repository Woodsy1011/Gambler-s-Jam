depth = -150;

global.pause = false
resumeButton = noone
mainMenuButton = noone
game_width = oCameraManager.game_width
game_height = oCameraManager.game_height

pauseGame = function()
{
	var cw = camera_get_view_width(oCameraManager.camera) / 2;	//adds a little buffer round the edges
	var ch = camera_get_view_height(oCameraManager.camera) / 2;
	var cx = round(camera_get_view_x(oCameraManager.camera));
	var cy = round(camera_get_view_y(oCameraManager.camera));
	
	global.pause = true
	resumeButton = instance_create_layer(cx + cw,cy + ch,"Managers",oButtonResume)
	resumeButton.image_xscale = 17
	resumeButton.image_yscale = 3
	resumeButton.depth = -1000
		
	mainMenuButton = instance_create_layer(cx + cw,cy + ch + 50,"Managers",oButtonMainMenu)
	mainMenuButton.image_xscale = 17
	mainMenuButton.image_yscale = 3
	mainMenuButton.depth = -1000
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