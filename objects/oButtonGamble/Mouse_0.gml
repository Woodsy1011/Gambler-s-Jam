event_inherited();

if instance_exists(oCrank) and instance_exists(oPlayer) and gambled = false
{
	gambled = true
	oPlayer.corruptHearts = oCrank.gambleHearts	
}