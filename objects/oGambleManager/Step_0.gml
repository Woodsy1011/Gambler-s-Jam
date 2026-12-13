if instance_exists(crank)
{
	heartsGambled = crank.gambleHearts
}

if instance_exists(confirmButton)
{
	if confirmButton.gambled = true and selectPowers = false
	{
		selectPowers = true
		instance_destroy(confirmButton)
		instance_destroy(crank)
		instance_destroy(leftButton)
		instance_destroy(rightButton)
		instance_destroy(oShop)
		if oPlayer.artefact_reroll >= 1
		{
			oPlayer.artefact_reroll -= 1
			var _button = instance_create_layer(game_width/2,game_height/2 - 100,"Managers",oButtonReroll)
			_button.image_xscale = 17
			_button.image_yscale = 3
			_button.depth = -100
		}
		
		selectCards()
	}
}

