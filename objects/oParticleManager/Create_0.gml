//----------Fire Damage----------
#region

global.sparks_particle_system = part_system_create_layer("Player", false);

//small parks
global.sprk_part_small = part_type_create();

part_type_sprite(global.sprk_part_small, sSpot, false, false, false);
part_type_colour_mix(global.sprk_part_small, #F63812, #FFFF30);
part_type_alpha2(global.sprk_part_small, 1, 0.5);
part_type_size(global.sprk_part_small, 0.25, 1, 0, 0);
part_type_orientation(global.sprk_part_small, 0, 90, 5, 3, true);
part_type_life(global.sprk_part_small, 15, 60);
part_type_speed(global.sprk_part_small, 0.5, 1.5, 0, 0.5);
part_type_direction(global.sprk_part_small, 60, 120, 0, 0);
part_type_gravity(global.sprk_part_small, 0.05, 270);

//bigger sparks
global.sprk_part_big = part_type_create();

part_type_sprite(global.sprk_part_big, sSpot, false, false, false);
part_type_colour_mix(global.sprk_part_big, #F63812, #FFFF30);
part_type_alpha2(global.sprk_part_big, 1, 0.5);
part_type_size(global.sprk_part_big, 0.5, 1.75, 0, 0);
part_type_orientation(global.sprk_part_big, 0, 0, 0, 0, true);
part_type_life(global.sprk_part_big, 10, 45);
part_type_speed(global.sprk_part_big, 2, 2.5, 0, 0.5);
part_type_direction(global.sprk_part_big, 60, 120, 0, 0);
part_type_gravity(global.sprk_part_big, 0.1, 270);

//embers (black bits)
global.sprk_part_ember = part_type_create();

part_type_colour_mix(global.sprk_part_ember, #430A02, #000000);
part_type_alpha2(global.sprk_part_ember, 1, 0)
part_type_size(global.sprk_part_ember, 1, 1.5, 0, 0);
part_type_orientation(global.sprk_part_ember, 0, 0, 0, 0, true);
part_type_life(global.sprk_part_ember, 30, 120);
part_type_speed(global.sprk_part_ember, 0.5, 1.5, 0, 3);
part_type_direction(global.sprk_part_ember, 60, 120, 0, 0);
part_type_gravity(global.sprk_part_ember, 0.1, 270);

#endregion

//----------Smoke Effect----------
#region
global.smoke_particle_system = part_system_create_layer("Player", false);

global.smoke_part = part_type_create();

part_type_sprite(global.smoke_part, sSmoke, false, false, false);
part_type_alpha2(global.smoke_part, 1, 0);
part_type_size(global.smoke_part, 1, 3, 0, 0);
part_type_orientation(global.smoke_part, 0, 90, 5, 3, true);
part_type_life(global.smoke_part, 15, 100);
part_type_speed(global.smoke_part, 0.5, 1.5, 0, 0.5);
part_type_direction(global.smoke_part, 45, 135, 0, 0);
part_type_gravity(global.smoke_part, 0.05, 90);

#endregion