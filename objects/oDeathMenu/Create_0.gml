game_width = oCameraManager.game_width
game_height = oCameraManager.game_height

mainMenuButton = instance_create_layer(game_width/2,game_height/2 + 100,"Managers",oButtonMainMenu)
mainMenuButton.image_xscale = 17
mainMenuButton.image_yscale = 3
mainMenuButton.depth = -100