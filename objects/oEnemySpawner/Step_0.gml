if (trigger_spawn) {
	spawned = true;
	trigger_spawn = false;
	
	groupData = []
	if (enemyGroup1 != noone) {
		array_push(groupData, [enemyGroup1, enemyAmount1]);
	}
	if (enemyGroup2 != noone) {
		array_push(groupData, [enemyGroup2, enemyAmount2]);
	}
	if (enemyGroup3 != noone) {
		array_push(groupData, [enemyGroup3, enemyAmount3]);
	}
	
	//pick a group to spawn
	if (array_length(groupData) > 0) {
		chosenGroup = groupData[irandom(max(0, array_length(groupData) - 1))];
		//failsafe in case you forgot to set an amount
		if (chosenGroup[1] == 0) {
			chosenGroup[1] = irandom_range(2, 4);
		}
		
		//spawn enemies in the group
		var _dist, _dir;
		if (chosenGroup[0] != oCrabHead) {
			for (var i = 0; i < chosenGroup[1] + global.level / 2; i++) {
				repeat (5) {
					_dist = irandom(spawnRadius);
					_dir = irandom(360);
					if (!check_tile_collision(x + lengthdir_x(_dist, _dir), y + lengthdir_y(_dist, _dir))) {
						instance_create_layer(x + lengthdir_x(_dist, _dir), y + lengthdir_y(_dist, _dir), "Enemies", chosenGroup[0]);
						break;
					}
				}
				oRoomLoadManager.enemies_in_room++;
			}
			
		} else {
			instance_create_layer(x, y, "Enemies", chosenGroup[0]);
			oRoomLoadManager.enemies_in_room++;
		}
	}
}