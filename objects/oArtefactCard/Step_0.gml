var _mx = mouse_x;
var _my = mouse_y;

var _w = sprite_get_width(sprite_index);
var _h = sprite_get_height(sprite_index);

if (point_in_rectangle(_mx, _my, x-_w/2, y-_h/2, x+_w/2, y+_h/2)) {
	//get bigger on hover
	if (image_xscale < hover_size) {
		image_xscale += hover_size_inc;
		image_yscale += hover_size_inc;
	}
	
	if (mouse_check_button_pressed(mb_left)) {

		switch artefactType.name2 {
			case "shootBullets":
				oPlayer.artefacts.shootBullets.enabled = true;
				oPlayer.artefacts.shootBullets.tier = artefactTier;
				//can also be activated by deflect bullets so we should make sure it doesnt exist already
				if (!oPlayer.bulletsExplodeAdded) {
					oPlayer.bulletsExplodeAdded = true;
					array_push(oPlayer.available_artefacts, oPlayer.artefacts.bulletsExplode);
				}
			break;
			case "bulletsExplode":
				oPlayer.artefacts.bulletsExplode.enabled = true;
				oPlayer.artefacts.bulletsExplode.tier = artefactTier;
			break;
			case "fireSword":
				oPlayer.artefacts.fireSword.enabled = true;
				oPlayer.artefacts.fireSword.tier = artefactTier;
				array_push(oPlayer.available_artefacts, oPlayer.artefacts.fireRange);
			break;
			case "fireRange":
				oPlayer.artefacts.fireRange.enabled = true;
				oPlayer.artefacts.fireRange.tier = artefactTier;
			break;
			case "deflectBullets":
				oPlayer.artefacts.deflectBullets.enabled = true;
				oPlayer.artefacts.deflectBullets.tier = artefactTier;
				//can also be activated by deflect bullets so we should make sure it doesnt exist already
				if (!oPlayer.bulletsExplodeAdded) {
					oPlayer.bulletsExplodeAdded = true;
					array_push(oPlayer.available_artefacts, oPlayer.artefacts.bulletsExplode);
				}
			break;
			case "playerDash":
				oPlayer.artefacts.playerDash.enabled = true;
				oPlayer.artefacts.playerDash.tier = artefactTier;
				array_push(oPlayer.available_artefacts, oPlayer.artefacts.dashBomb);
			break;
			case "dashBomb":
				oPlayer.artefacts.dashBomb.enabled = true;
				oPlayer.artefacts.dashBomb.tier = artefactTier;
			break;
			case "enemiesExplode":
				oPlayer.artefacts.enemiesExplode.enabled = true;
				oPlayer.artefacts.enemiesExplode.tier = artefactTier;
			break;
			case "chargeAttack":
				oPlayer.artefacts.chargeAttack.enabled = true;
				oPlayer.artefacts.chargeAttack.tier = artefactTier;
			break;
			case "secondWind":
				oPlayer.artefacts.secondWind.enabled = true;
				oPlayer.artefacts.secondWind.tier = artefactTier;
				array_push(oPlayer.available_artefacts, oPlayer.artefacts.cursedWind);
			break;
			case "cursedWind":
				oPlayer.artefacts.cursedWind.enabled = true;
				oPlayer.artefacts.cursedWind.tier = artefactTier;
			break;
			case "createHealth":
				oPlayer.artefacts.createHealth.enabled = true;
				oPlayer.artefacts.createHealth.tier = artefactTier;
			break;
			case "placeFlowers":
				oPlayer.artefacts.placeFlowers.enabled = true;
				oPlayer.artefacts.placeFlowers.tier = artefactTier;
				array_push(oPlayer.available_artefacts, oPlayer.artefacts.flowersFire);
			break;
			case "flowersFire":
				oPlayer.artefacts.flowersFire.enabled = true;
				oPlayer.artefacts.flowersFire.tier = artefactTier;
			break;
			case "multiSword":
				oPlayer.artefacts.multiSword.enabled = true;
				oPlayer.artefacts.multiSword.tier = artefactTier;
			break;
		}
		
		show_debug_message(oPlayer.available_artefacts[artefactIndex])
		show_debug_message("--------------------------------")
		array_delete(oPlayer.available_artefacts,artefactIndex,1)
		show_debug_message(oPlayer.available_artefacts)
		oPlayer.player_state = states.normal;
		oPlayer.image_speed = 1
		
		if instance_exists(oGambleManager)
		{
			oGambleManager.deleteCards()
		}
	}
	
} else if (image_xscale > 1) {
	image_xscale -= hover_size_inc;
	image_yscale -= hover_size_inc;
}