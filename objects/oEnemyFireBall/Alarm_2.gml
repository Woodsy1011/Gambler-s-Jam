//on collision with player
//delayed in an alarm so the player can receive damage before this is deleted
instance_create_layer(x,y,"Enemies", oExplosion, {
	image_xscale : explosionSize,
	image_yscale : explosionSize,
});
instance_destroy()