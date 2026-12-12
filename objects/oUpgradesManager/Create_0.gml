game_width = oCameraManager.game_width + 120
game_height = oCameraManager.game_height
offset = 120
max_selection = 2
selected = 0 
createButton = false
can_select_cards = true

button_confirm = noone

move_speed_card = instance_create_layer((game_width/2) - (offset * 3),game_height/2,"Managers", oUpgradeCard)
move_speed_card.upgradeType = "move_speed_card"

sword_damage_card = instance_create_layer((game_width/2) - (offset * 2),game_height/2,"Managers", oUpgradeCard)
sword_damage_card.upgradeType = "sword_damage_card"

sword_range_card = instance_create_layer((game_width/2) - (offset * 1),game_height/2,"Managers", oUpgradeCard)
sword_range_card.upgradeType = "sword_range_card"

attack_speed_card = instance_create_layer((game_width/2) ,game_height/2,"Managers", oUpgradeCard)
attack_speed_card.upgradeType = "attack_speed_card"

artefact_reroll_card = instance_create_layer((game_width/2) + (offset * 1),game_height/2,"Managers", oUpgradeCard)
artefact_reroll_card.upgradeType = "artefact_reroll_card"

heal_hearts_card = instance_create_layer((game_width/2) + (offset * 2),game_height/2,"Managers", oUpgradeCard)
heal_hearts_card.upgradeType = "heal_hearts_card"
