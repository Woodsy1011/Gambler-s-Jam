if (card_surf == -1 || !surface_exists(card_surf)) {
	card_surf = surface_create(sprite_get_width(sprite_index), sprite_get_height(sprite_index));
}

var _surf_w = surface_get_width(card_surf);
var _surf_h = surface_get_width(card_surf);

surface_set_target(card_surf);
draw_clear_alpha(c_black, 0);

draw_sprite(sprite_index, image_index, _surf_w / 2, _surf_h / 2 + 20);

//draw name
draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_colour(c_white)
draw_set_font(global.pixel_font);

draw_text(_surf_w / 2, _surf_h / 2 - 20, description);

draw_text_transformed(_surf_w / 2, _surf_h / 2 + 30, value_gain,2,2,0)

var y_offset = 74
var x_offset = 3

switch upgradeType
{
	case "move_speed_card":
		draw_text(_surf_w / 2 + x_offset, _surf_h / 2 + y_offset, oPlayer.move_speed_number);
	break
			
	case "sword_damage_card":
		draw_text(_surf_w / 2 + x_offset, _surf_h / 2 + y_offset, oPlayer.sword_damage_number);
	break
			
	case "sword_range_card":
		draw_text(_surf_w / 2 + x_offset, _surf_h / 2 + y_offset, oPlayer.sword_range_number);
	break
			
	case "attack_speed_card":
		draw_text(_surf_w / 2 + x_offset, _surf_h / 2 + y_offset, oPlayer.attack_speed_number);
	break
			
	case "artefact_reroll_card":
		draw_text(_surf_w / 2 + x_offset, _surf_h / 2 + y_offset, oPlayer.artefact_reroll_number);
	break
			
	case "heal_hearts_card":
		draw_text(_surf_w / 2 + x_offset, _surf_h / 2 + y_offset, oPlayer.heal_hearts_number);
	break
}

draw_set_halign(fa_left);
draw_set_halign(fa_top);

surface_reset_target();

//offst position by size so it scales in the middle
var _x = x -_surf_w/2 - image_xscale * (sprite_width - _surf_w) / 2;
var _y = y -_surf_h/2 - image_yscale * (sprite_width - _surf_w) / 2;

draw_surface_ext(card_surf, _x, _y, image_xscale, image_yscale, 0, c_white, 1);