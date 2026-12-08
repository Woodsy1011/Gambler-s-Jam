if global.pause = false
{
if place_meeting(x,y,oPlayer) and trigger = false
{
	spikeTimer = spikeTimerMax
	trigger = true
}

if spikeTimer = spikeTimerMax - 30
{
	spike = instance_create_depth(x,y,0, oSpike)
	spike.image_xscale = image_xscale
	spike.image_yscale = image_yscale
	spike.x = x
	spike.y = y
	spike.depth = 219
}

if spikeTimer = spikeTimerMax - 70
{
	instance_destroy(spike)
}

if spikeTimer > 0
{
	spikeTimer--
}
else
{
	trigger = false
}

}