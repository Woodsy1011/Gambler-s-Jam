audio_play_sound(Explosion,0,false);
camera_shake(9, 20, 0.3);
part_particles_create(global.smoke_particle_system, x + choose(0,2,4), y, global.smoke_part, 6);
part_particles_create(global.smoke_particle_system, x + choose(0,2,4), y - 5, global.smoke_part, 6);
part_particles_create(global.smoke_particle_system, x + choose(0,2,4), y + 5, global.smoke_part, 6);