oPlayer.player_state = states.normal;

oPlayer.available_artefacts[artefactType].enabled = true
oPlayer.available_artefacts[artefactType].tier = artefactTier

show_debug_message()

array_delete(oPlayer.available_artefacts,artefactType,1)

if instance_exists(oGambleManager)
{
	oGambleManager.deleteCards()
}