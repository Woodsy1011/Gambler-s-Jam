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
		instance_destroy(oShop)
		var artefacts = [0]
		
		for (var i = 0; i < array_length(oPlayer.available_artefacts); i++)
		{
			var currentArtefact = oPlayer.available_artefacts[i]
			var artefactThreshold = currentArtefact.tierThresholds
			
		    if artefactThreshold <= heartsGambled
		    {
		        array_push(artefacts,i)
		    }
		}
		
		show_debug_message(artefacts)
		
		
		
		var card_1 = instance_create_layer(game_width/2 - 200,game_height/2,"Managers", oArtefactCard)
		var card_2 = instance_create_layer(game_width/2,game_height/2,"Managers", oArtefactCard)
		var card_3 = instance_create_layer(game_width/2 + 200,game_height/2,"Managers", oArtefactCard)
	}
}