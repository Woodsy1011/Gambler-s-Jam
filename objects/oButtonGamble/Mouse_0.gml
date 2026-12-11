event_inherited();

if instance_exists(oCrank) and instance_exists(oPlayer) and gambled = false
{
	if oCrank.gambleHearts > 0
	{
		if oCrank.gambleHearts < oPlayer.playerHealthMax
		{
			gambled = true
			oPlayer.corruptHearts = oCrank.gambleHearts
			oPlayer.playerHealthMax -= oPlayer.corruptHearts
			if oPlayer.playerHealth > oPlayer.playerHealthMax
			{
				oPlayer.playerHealth = oPlayer.playerHealthMax
			}
		}
	}
}