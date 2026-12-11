game_width = oCameraManager.game_width
game_height = oCameraManager.game_height
selectPowers = false
heartsGambled = 0

confirmButton = instance_create_layer(game_width/2,game_height/2,"Managers",oButtonGamble)
confirmButton.image_xscale = 17
confirmButton.image_yscale = 3
confirmButton.depth = -100
crank = instance_create_layer(game_width/2,game_height/2 + 100,"Managers",oCrank)
crank.depth = -100