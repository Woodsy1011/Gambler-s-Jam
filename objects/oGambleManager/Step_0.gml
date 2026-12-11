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
		var _index = irandom(array_length(selectableArtefacts)-1);
		if _index >= 0 && array_length(selectableArtefacts) > 0 {
			array_push(selectedArtefacts, [selectableArtefacts[_index], _index]);
			array_delete(selectableArtefacts, _index, 1);
		}
		
		_index = irandom(array_length(selectableArtefacts)-1);
		if _index >= 0 && array_length(selectableArtefacts) > 0 {
			array_push(selectedArtefacts, [selectableArtefacts[_index], _index]);
			array_delete(selectableArtefacts, _index, 1);
		}
		
		_index = irandom(array_length(selectableArtefacts)-1);
		if _index >= 0 && array_length(selectableArtefacts) > 0 {
			array_push(selectedArtefacts, [selectableArtefacts[_index], _index]);
			array_delete(selectableArtefacts, _index, 1);
		}
		
		
		var tiers = []
		
		//Finds the highest tier that matches what the player gambled
		for (var i = 0; i < array_length(selectedArtefacts); i++)
		{
			var currentArtefact = selectedArtefacts[i][0]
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
		
		
		var _card_offset = 200;
		
		//Creates cards corresponding the artifacts selected and their tiers
		if (array_length(selectedArtefacts) >= 1) {
			card_1 = instance_create_layer(game_width/2 - _card_offset,game_height/2,"Managers", oArtefactCard);
			card_1.artefactType = selectedArtefacts[0][0];
			card_1.artefactTier = tiers[0];
			card_1.artefactName = selectedArtefacts[0][0].name;
			card_1.artefactIndex = selectedArtefacts[0][1];
			card_1.image_index = tiers[0] - 1;
			card_1.symbolIndex = selectedArtefacts[0][0].iconIndex;
		}
		
		if (array_length(selectedArtefacts) >= 2) {
			card_2 = instance_create_layer(game_width/2,game_height/2,"Managers", oArtefactCard);
			card_2.artefactType = selectedArtefacts[1][0];
			card_2.artefactTier = tiers[1];
			card_2.artefactName = selectedArtefacts[1][0].name;
			card_2.artefactIndex = selectedArtefacts[0][1];
			card_2.image_index = tiers[1] - 1;
			card_2.symbolIndex = selectedArtefacts[1][0].iconIndex;
		}
		
		if (array_length(selectedArtefacts) >= 3) {
			card_3 = instance_create_layer(game_width/2 + _card_offset,game_height/2,"Managers", oArtefactCard);
			card_3.artefactType = selectedArtefacts[2][0];
			card_3.artefactTier = tiers[2];
			card_3.artefactName = selectedArtefacts[2][0].name;
			card_3.artefactIndex = selectedArtefacts[0][1];
			card_3.image_index = tiers[2] - 1;
			card_3.symbolIndex  = selectedArtefacts[2][0].iconIndex;
		}
	}
}

