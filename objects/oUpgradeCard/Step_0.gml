if global.pause = false and oUpgradesManager.can_select_cards = true
{
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

var _w = sprite_get_width(sprite_index);
var _h = sprite_get_height(sprite_index);

if (point_in_rectangle(_mx, _my, x-_w/2, y-_h/2, x+_w/2, y+_h/2)) 
{
	//get bigger on hover
	if (image_xscale < hover_size) {
		image_xscale += hover_size_inc;
		image_yscale += hover_size_inc;
	}
	
	if (mouse_check_button_pressed(mb_left))
	{
		if selected = false
		{
			audio_play_sound(UpgradeSelected,0,false)
			if oUpgradesManager.selected < oUpgradesManager.max_selection
			{
				selected = true
				oUpgradesManager.selected += 1
				switch upgradeType
				{
					case "move_speed_card":
						oPlayer.move_speed_number += 1
						oPlayer.move_speed_mult += 0.2
					break
			
					case "sword_damage_card":
						oPlayer.sword_damage_number += 1
						oPlayer.sword_damage_mult += 0.5
					break
			
					case "sword_range_card":
						oPlayer.sword_range_number += 1
						oPlayer.sword_range_mult += 0.2
					break
			
					case "attack_speed_card":
						oPlayer.attack_speed_number += 1
						oPlayer.attack_speed_div += 0.2 
					break
			
					case "artefact_reroll_card":
						oPlayer.artefact_reroll_number += 1
						oPlayer.artefact_reroll += 1
					break
			
					case "heal_hearts_card":
						oPlayer.heal_hearts_number += 1
						oPlayer.heal_hearts += 1
					break
				}
			}
		}
		else
		{
			selected = false
			audio_play_sound(UpgradeDeselected,0,false)
			oUpgradesManager.selected -= 1
			switch upgradeType
			{
				case "move_speed_card":
					oPlayer.move_speed_number -= 1
					oPlayer.move_speed_mult -= 0.2
				break
			
				case "sword_damage_card":
					oPlayer.sword_damage_number -= 1
					oPlayer.sword_damage_mult -= 0.5
				break
			
				case "sword_range_card":
					oPlayer.sword_range_number -= 1
					oPlayer.sword_range_mult -= 0.2
				break
			
				case "attack_speed_card":
					oPlayer.attack_speed_number -= 1
					oPlayer.attack_speed_div -= 0.2 
				break
			
				case "artefact_reroll_card":
					oPlayer.artefact_reroll_number -= 1
					oPlayer.artefact_reroll -= 1
				break
			
				case "heal_hearts_card":
					oPlayer.heal_hearts_number -= 1
					oPlayer.heal_hearts -= 1
				break
			}
		}
	}
	
} else if selected = true
{
	//get slightly smaller if selected but not hovered over
	if (image_xscale != selected_size) {
		image_xscale += hover_size_inc * sign(selected_size - image_xscale);
		image_yscale += hover_size_inc * sign(selected_size - image_yscale);
		
		if (abs(selected_size - image_xscale) <= hover_size_inc / 2) {
			image_xscale = selected_size;
			image_yscale = selected_size;
		}
	}
}
else if (image_xscale > 1)
{
	image_xscale -= hover_size_inc;
	image_yscale -= hover_size_inc;
}
}