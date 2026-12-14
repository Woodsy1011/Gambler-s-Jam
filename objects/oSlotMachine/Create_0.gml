depth = 0
squashTimer = 0

image_xscale = 1
image_yscale = 1

squash_x = 1
squash_y = 1
squash_angle = 0
squashTime = 25

part_x_distance = 20
part_y_distance = -30
part_y_offset = -5

if global.level > 2
{
	instance_create_layer(x + 100,y,"Managers",oTorch)
	instance_create_layer(x - 100,y,"Managers",oTorch)
}

wall = instance_create_layer(x - 52, y - 48, "Managers", oWall, {
	image_xscale : 3.25,
	image_yscale : 5/3,
});

disappear = function()
{
	for (var i = 0; i < 4; i++)
	{
		part_particles_create(global.smoke_particle_system, x, y + (i*part_y_distance) + part_y_offset, global.smoke_part, 3);
		part_particles_create(global.smoke_particle_system, x + part_x_distance, y + (i*part_y_distance) + part_y_offset, global.smoke_part, 3);
		part_particles_create(global.smoke_particle_system, x - part_x_distance, y + (i*part_y_distance) + part_y_offset, global.smoke_part, 3);
		part_particles_create(global.smoke_particle_system, x + part_x_distance * 2, y + (i*part_y_distance) + part_y_offset, global.smoke_part, 3);
		part_particles_create(global.smoke_particle_system, x - part_x_distance * 2, y + (i*part_y_distance) + part_y_offset, global.smoke_part, 3);
	}
	instance_destroy(wall);
	instance_destroy()
}