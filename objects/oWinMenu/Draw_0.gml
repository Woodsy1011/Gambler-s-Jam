draw_sprite_tiled(sGreyBackground,0,0,0)

draw_set_font(global.pixel_font)
draw_set_halign(fa_center)
draw_set_valign(fa_center)
draw_text_transformed(game_width/2,game_height/2 - 100,"You WIN",5,5,0)
draw_text_transformed(game_width/2,game_height/2,"Final Score: " + string(global.playerScore),5,5,0)