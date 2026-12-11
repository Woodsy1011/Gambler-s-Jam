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
		
		var selectableArtefacts = []
		var selectedArtefacts = []
		
		//Checks if first threshold is within gambled range and places it into an array it it does
		for (var p = 0; p < array_length(oPlayer.available_artefacts); p++)
		{
			var currentArtefact = oPlayer.available_artefacts[p]
			if currentArtefact.tierThresholds[0] <= heartsGambled
			{
				array_push(selectableArtefacts, currentArtefact)
			}
		}
		
		//Pushes randomly selected artefacts
		array_shuffle(selectableArtefacts)
		array_push(selectedArtefacts, selectableArtefacts[0])
		array_push(selectedArtefacts, selectableArtefacts[1])
		array_push(selectedArtefacts, selectableArtefacts[2])
		
		
		var tiers = []
		
		//Finds the highest tier that matches what the player gambled
		for (var i = 0; i < array_length(selectedArtefacts); i++)
		{
			var currentArtefact = selectedArtefacts[i]
			var highestThreshold = 0
			
			for (var j = 0; j < array_length(currentArtefact.tierThresholds); j++)
			{
				var currentThreshold = currentArtefact.tierThresholds[j]
				
				if currentThreshold <= heartsGambled
			    {
			        highestThreshold = j + 1
			    }
			}
			array_push(tiers,highestThreshold)
		}
		
		
		//Creates cards corresponding the artifacts selected and their tiers
		card_1 = instance_create_layer(game_width/2 - 200,game_height/2,"Managers", oArtefactCard)
		card_1.artefactName = selectedArtefacts[0].name
		card_1.artefactTier = tiers[0]
		card_1.asignTier()
		card_1.asignSymbol()
		show_debug_message(card_1.artefactName)
		
		for (var c1 = 0; c1 < array_length(oPlayer.available_artefacts); c1++)
		{
			if selectedArtefacts[0] = oPlayer.available_artefacts[c1]
			{
				card_1.artefactType = c1
			}
		}
		
		card_2 = instance_create_layer(game_width/2,game_height/2,"Managers", oArtefactCard)
		card_2.artefactName = selectedArtefacts[1].name
		card_2.artefactTier = tiers[1]
		card_2.asignTier()
		card_2.asignSymbol()
		show_debug_message(card_2.artefactName)
		
		for (var c2 = 0; c2 < array_length(oPlayer.available_artefacts); c2++)
		{
			if selectedArtefacts[1] = oPlayer.available_artefacts[c2]
			{
				card_1.artefactType = c2
			}
		}
		
		card_3 = instance_create_layer(game_width/2 + 200,game_height/2,"Managers", oArtefactCard)
		card_3.artefactName = selectedArtefacts[2].name
		card_3.artefactTier = tiers[2]
		card_3.asignTier()
		card_3.asignSymbol()
		show_debug_message(card_3.artefactName)
		
		for (var c3 = 0; c3 < array_length(oPlayer.available_artefacts); c3++)
		{
			if selectedArtefacts[2] = oPlayer.available_artefacts[c3]
			{
				card_1.artefactType = c3
			}
		}
	}
}

