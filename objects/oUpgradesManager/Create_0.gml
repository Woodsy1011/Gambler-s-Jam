audio_stop_all()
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
move_speed_card.description = "Increase\nyour move\nspeed by:"
move_speed_card.value_gain = string(((oPlayer.move_speed_number + 1) * 20)) + "%"
move_speed_card.playerNumber = oPlayer.move_speed_number

sword_damage_card = instance_create_layer((game_width/2) - (offset * 2),game_height/2,"Managers", oUpgradeCard)
sword_damage_card.upgradeType = "sword_damage_card"
sword_damage_card.description = "Increase\nyour sword\ndamage by:"
sword_damage_card.value_gain = string(((oPlayer.sword_damage_number + 1) * 50)) + "%"

sword_range_card = instance_create_layer((game_width/2) - (offset * 1),game_height/2,"Managers", oUpgradeCard)
sword_range_card.upgradeType = "sword_range_card"
sword_range_card.description = "Increase\nyour sword\nrange by:"
sword_range_card.value_gain = string(((oPlayer.sword_range_number + 1) * 20)) + "%"


attack_speed_card = instance_create_layer((game_width/2) ,game_height/2,"Managers", oUpgradeCard)
attack_speed_card.upgradeType = "attack_speed_card"
attack_speed_card.description = "Increase\nyour sword\nspeed by:"
attack_speed_card.value_gain = string(((oPlayer.attack_speed_number + 1) * 20)) + "%"

artefact_reroll_card = instance_create_layer((game_width/2) + (offset * 1),game_height/2,"Managers", oUpgradeCard)
artefact_reroll_card.upgradeType = "artefact_reroll_card"
artefact_reroll_card.description = "Increase\nnumber of\nslot machine\nrerolls by:"
artefact_reroll_card.value_gain = string((oPlayer.artefact_reroll_number + 1)) + "x"

heal_hearts_card = instance_create_layer((game_width/2) + (offset * 2),game_height/2,"Managers", oUpgradeCard)
heal_hearts_card.upgradeType = "heal_hearts_card"
heal_hearts_card.description = "Heal your\nhealth each\nround by:"
heal_hearts_card.value_gain = string((oPlayer.heal_hearts_number + 1)) + "x"
