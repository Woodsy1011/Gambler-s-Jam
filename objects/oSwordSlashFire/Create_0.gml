fire_particles = function(x_point, y_point)
{
	particle_x = 3
	particle_y = 3
	part_particles_create(global.sparks_particle_system, x_point - particle_x, y_point, global.sprk_part_small, 3);
	part_particles_create(global.sparks_particle_system, x_point - particle_x, y_point, global.sprk_part_big, 2);
	part_particles_create(global.sparks_particle_system, x_point, y_point + particle_y, global.sprk_part_ember, 1);
	part_particles_create(global.sparks_particle_system, x_point, y_point + particle_y, global.sprk_part_small, 3);
	part_particles_create(global.sparks_particle_system, x_point, y_point + particle_y, global.sprk_part_big, 2);
	part_particles_create(global.sparks_particle_system, x_point + particle_x, y_point, global.sprk_part_small, 3);
	part_particles_create(global.sparks_particle_system, x_point + particle_x, y_point, global.sprk_part_ember, 1);
	part_particles_create(global.sparks_particle_system, x_point + particle_x, y_point, global.sprk_part_big, 2);
	draw_light_radial(c_orange, x_point, y_point, 10);
}