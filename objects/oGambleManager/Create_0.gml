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

card_1 = noone
card_2 = noone
card_3 = noone

deleteCards = function()
{
	instance_destroy(card_1.symbol)
	instance_destroy(card_1)
	instance_destroy(card_2.symbol)
	instance_destroy(card_2)
	instance_destroy(card_3.symbol)
	instance_destroy(card_3)
	instance_destroy()
}
randomise();
randomise();
randomise();
randomise();
