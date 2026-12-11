if (card_surf == -1 || !surface_exists(card_surf)) {
	card_surf = surface_create(sprite_get_width(sprite_index), sprite_get_height(sprite_index));
}

var _surf_w = surface_get_width(card_surf);
var _surf_h = surface_get_width(card_surf);

surface_set_target(card_surf);
draw_clear_alpha(c_black, 0);

draw_sprite(sprite_index, image_index, _surf_w / 2, _surf_h / 2 + 20);

//draw symbol
draw_sprite(sArtefactSymbols, symbol_index, _surf_w / 2, _surf_h / 2);

//draw name
draw_set_halign(fa_center);
draw_set_halign(fa_middle);
draw_set_font(global.pixel_font);
draw_text(_surf_w / 2, _surf_h / 2 + 39, string(artefactName));
draw_set_halign(fa_left);
draw_set_halign(fa_top);

surface_reset_target();

//offst position by size so it scales in the middle
var _x = x -_surf_w/2 - image_xscale * (sprite_width - _surf_w) / 2;
var _y = y -_surf_h/2 - image_yscale * (sprite_width - _surf_w) / 2;

draw_surface_ext(card_surf, _x, _y, image_xscale, image_yscale, 0, c_white, 1);