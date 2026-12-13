var cw = camera_get_view_width(oCameraManager.camera) / 2;	//adds a little buffer round the edges
var ch = camera_get_view_height(oCameraManager.camera) / 2;

mainMenuButton = instance_create_layer(cw,ch + 100,"Managers",oButtonMainMenu)
mainMenuButton.image_xscale = 17
mainMenuButton.image_yscale = 3
mainMenuButton.depth = -100