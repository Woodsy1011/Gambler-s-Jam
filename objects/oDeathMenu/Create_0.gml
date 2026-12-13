var cw = camera_get_view_width(oCameraManager.camera) / 2 + 2;
var ch = camera_get_view_height(oCameraManager.camera) / 2 + 2;
var cx = round(camera_get_view_x(oCameraManager.camera));
var cy = round(camera_get_view_y(oCameraManager.camera));

mainMenuButton = instance_create_layer(cx + cw,cy + ch + 100,"Managers",oButtonMainMenu)
mainMenuButton.image_xscale = 17
mainMenuButton.image_yscale = 3
mainMenuButton.depth = -100