instance_destroy(oGambleManager.card_1)
instance_destroy(oGambleManager.card_2)
instance_destroy(oGambleManager.card_3)
oGambleManager.selectCards()
if oPlayer.artefact_reroll >= 1
{
	oPlayer.artefact_reroll -= 1
	var _button = instance_create_layer(oGambleManager.game_width/2,oGambleManager.game_height/2 - 100,"Managers",oButtonReroll)
	_button.image_xscale = 17
	_button.image_yscale = 3
	_button.depth = -100
}
alarm[1] = 1
