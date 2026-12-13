game_width = oRoomLoadManager.room_positions[oRoomLoadManager.player_room_coords[0]][oRoomLoadManager.player_room_coords[1]][0];
game_height = oRoomLoadManager.room_positions[oRoomLoadManager.player_room_coords[0]][oRoomLoadManager.player_room_coords[1]][1];
selectPowers = false
heartsGambled = 0

var cw = camera_get_view_width(oCameraManager.camera) / 2;	//adds a little buffer round the edges
var ch = camera_get_view_height(oCameraManager.camera) / 2;

confirmButton = instance_create_layer(game_width,game_height + 150,"Managers",oButtonGamble)
confirmButton.image_xscale = 17
confirmButton.image_yscale = 3
confirmButton.depth = -100

leftButton = instance_create_layer(game_width - 100,game_height + 50,"Managers",oArrowLeft)
leftButton.image_xscale = 1
leftButton.image_yscale = 1
leftButton.depth = -100

rightButton = instance_create_layer(game_width + 100,game_height + 50,"Managers",oArrowRight)
rightButton.image_xscale = 1
rightButton.image_yscale = 1
rightButton.depth = -100

crank = instance_create_layer(game_width,game_height + 50,"Managers",oCrank)
crank.depth = -100

card_1 = noone
card_2 = noone
card_3 = noone

deleteCards = function()
{
	if instance_exists(card_1)
	{
		instance_destroy(card_1)
	}
	if instance_exists(card_2)
	{
		instance_destroy(card_2)
	}
	if instance_exists(card_3)
	{
		instance_destroy(card_3)
	}
	if instance_exists(oSlotMachine)
	{
		oSlotMachine.disappear()
	}
	instance_destroy()
	instance_create_layer(x,y,"Managers", oShop)
}

selectCards = function()
{
		var selectableArtefacts = []
		var selectedArtefacts = []
		
		//Checks if first threshold is within gambled range and places it into an array it it does
		for (var p = 0; p < array_length(oPlayer.available_artefacts); p++)
		{
			var currentArtefact = oPlayer.available_artefacts[p]
			if currentArtefact.tierThresholds[0] <= heartsGambled
			{
				array_push(selectableArtefacts, [currentArtefact,p])
			}
		}
		
		//Pushes randomly selected artefacts
		array_shuffle(selectableArtefacts)
		var _index = irandom(array_length(selectableArtefacts)-1);
		if _index >= 0 && array_length(selectableArtefacts) > 0 {
			array_push(selectedArtefacts, selectableArtefacts[_index]);
			array_delete(selectableArtefacts, _index, 1);
		}
		
		_index = irandom(array_length(selectableArtefacts)-1);
		if _index >= 0 && array_length(selectableArtefacts) > 0 {
			array_push(selectedArtefacts, selectableArtefacts[_index]);
			array_delete(selectableArtefacts, _index, 1);
		}
		
		_index = irandom(array_length(selectableArtefacts)-1);
		if _index >= 0 && array_length(selectableArtefacts) > 0 {
			array_push(selectedArtefacts, selectableArtefacts[_index]);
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
			card_1 = instance_create_layer(game_width - _card_offset,game_height,"Managers", oArtefactCard);
			card_1.artefactType = selectedArtefacts[0][0];
			card_1.artefactTier = tiers[0];
			card_1.artefactName = selectedArtefacts[0][0].name;
			card_1.artefactIndex = selectedArtefacts[0][1];
			card_1.image_index = tiers[0] - 1;
			card_1.symbolIndex = selectedArtefacts[0][0].iconIndex;
		}
		
		if (array_length(selectedArtefacts) >= 2) {
			card_2 = instance_create_layer(game_width,game_height,"Managers", oArtefactCard);
			card_2.artefactType = selectedArtefacts[1][0];
			card_2.artefactTier = tiers[1];
			card_2.artefactName = selectedArtefacts[1][0].name;
			card_2.artefactIndex = selectedArtefacts[1][1];
			card_2.image_index = tiers[1] - 1;
			card_2.symbolIndex = selectedArtefacts[1][0].iconIndex;
		}
		
		if (array_length(selectedArtefacts) >= 3) {
			card_3 = instance_create_layer(game_width + _card_offset,game_height,"Managers", oArtefactCard);
			card_3.artefactType = selectedArtefacts[2][0];
			card_3.artefactTier = tiers[2];
			card_3.artefactName = selectedArtefacts[2][0].name;
			card_3.artefactIndex = selectedArtefacts[2][1];
			card_3.image_index = tiers[2] - 1;
			card_3.symbolIndex  = selectedArtefacts[2][0].iconIndex;
		}
}

randomise();

