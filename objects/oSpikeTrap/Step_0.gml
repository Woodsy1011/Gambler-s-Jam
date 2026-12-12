if global.pause = false
{
if place_meeting(x,y,oPlayer) and trigger = false
{
	spikeTimer = spikeTimerMax
	trigger = true
	image_speed = 1
}

if spikeTimer = spikeTimerMax - 30
{
	image_speed = 0
	image_index = 0
	spike = instance_create_depth(x,y,0, oSpike)
	spike.image_xscale = image_xscale
	spike.image_yscale = image_yscale
	spike.x = x
	spike.y = y - 3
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