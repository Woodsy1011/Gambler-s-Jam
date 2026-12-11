debug_fps = floor(fps_real);
alarm_set(0, 20);

font_add_enable_aa(false);
global.pixel_font = font_add("Fonts/editundo.ttf", 10, false, false, 32, 128);
draw_set_font(global.pixel_font);

vignette_timer = 0;
vignette_timer_max = 30;
vignette_opacity = 0.8;
prev_player_health = 12;