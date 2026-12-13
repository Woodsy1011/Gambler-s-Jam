show_debug_message(global.level)
//camera stuff
var cw = camera_get_view_width(oCameraManager.camera) / 2 + 2;	//adds a little buffer round the edges
var ch = camera_get_view_height(oCameraManager.camera) / 2 + 2;
var cx = round(camera_get_view_x(oCameraManager.camera));
var cy = round(camera_get_view_y(oCameraManager.camera));

//create surfaces
if (surf_light_1 == -1 || !surface_exists(surf_light_1)) {
	surf_light_1 = surface_create(cw, ch);
}

if (surf_light_2 == -1 || !surface_exists(surf_light_2)) {
	surf_light_2 = surface_create(cw, ch);
}

if (surf_dark == -1 || !surface_exists(surf_dark)) {
	surf_dark = surface_create(cw, ch);
}

if (surf_ellipse_corner == -1 || !surface_exists(surf_ellipse_corner)) {
	surf_ellipse_corner = surface_create(ellipse_corner_size, ellipse_corner_size);
	
	surface_set_target(surf_ellipse_corner);
	draw_clear_alpha(c_black, 0);
	
	draw_circle_colour(0, 0, ellipse_corner_size, c_white, c_black, false);
	surface_reset_target();
}


//temporary
if (keyboard_check(vk_up)) {
	scene_brightness += 0.02;
}

if (keyboard_check(vk_down)) {
	scene_brightness -= 0.02;
}


//pass some environmental lights in
//draw_light_radial(c_blue, 300, 100, 50);
//draw_light_radial(c_red, 250, 0, 50);
//draw_light_radial(c_lime, 300, 45, 50);
//draw_light_radial(c_fuchsia, 275, 60, 50);

/*
//central fill
draw_light_rect(c_orange, 0, -50, 60, -1);

//bottom segment
draw_light_rect_grad(c_orange, 0, 0, 60, 80, "down");
draw_light_ellipse_corner(c_orange, 61, 0, 35, 80);
draw_light_ellipse_corner(c_orange, 0, 0, -35, 80);

//top segment
draw_light_rect_grad(c_orange, 0, -50, 60, -130, "up");
draw_light_ellipse_corner(c_orange, 61, -50, 35, -80);
draw_light_ellipse_corner(c_orange, 0, -50, -35, -80);

*/
 

//--------------------------------- LIGHT SURFACE 1 ---------------------------------
surface_set_target(surf_light_1);
draw_clear_alpha(c_black, 0);

gpu_set_blendmode_ext(bm_inv_dest_alpha, bm_one);
shader_set(shdBlackToAlphaShape);


//draw lights sequentially
var _x, _y, _x2, _y2;
for (var i = 0; i < array_length(lights_to_draw); i++) {
	var l = lights_to_draw[i];
	if (l != undefined && typeof(l.col) == "number" && l.col > 0) {
		switch lights_to_draw[i].light_type
		{
			case "radial":
				_x = l.col_x - cx + 1;
				_y = l.col_y - cy + 1;
				draw_circle_colour(_x / 2, _y / 2, l.light_radius, l.col, c_black, false);
			break;
			
			case "ellipse":
				_x = l.col_x - (l.col_w / 2) - cx + 1;
				_y = l.col_y - (l.col_h / 2) - cy + 1;
				_x2 = l.col_x + (l.col_w / 2) - cx + 1;
				_y2 = l.col_y + (l.col_h / 2) - cy + 1;
				_x /= 2;
				_y /= 2;
				_x2 /= 2;
				_y2 /= 2;
				draw_ellipse_colour(_x, _y, _x2, _y2, l.col, c_black, false);
			break;
			
			case "ellipse_corner":
				_x = l.col_x - cx + 1;
				_y = l.col_y - cy + 1;
				_x /= 2;
				_y /= 2;
				shader_set(shdBlackToAlphaSprite);
				draw_surface_ext(surf_ellipse_corner, _x, _y, l.col_w / ellipse_corner_size, l.col_h / ellipse_corner_size, 0, l.col, 1);
				shader_set(shdBlackToAlphaShape);
			break;
			
			case "rect":
				_x = l.col_x1 - cx + 1;
				_y = l.col_y1 - cy + 1;
				_x2 = l.col_x2 - cx + 1;
				_y2 = l.col_y2 - cy + 1;
				_x /= 2;
				_y /= 2;
				_x2 /= 2;
				_y2 /= 2;
				draw_rectangle_color(_x, _y, _x2, _y2, l.col, l.col, l.col, l.col, false);
			break;
			
			case "rect_grad":
				_x = l.col_x1 - cx + 1;
				_y = l.col_y1 - cy + 1;
				_x2 = l.col_x2 - cx + 1;
				_y2 = l.col_y2 - cy + 1;
				_x /= 2;
				_y /= 2;
				_x2 /= 2;
				_y2 /= 2;
				switch l.col_dir
				{
					case "left":
						draw_rectangle_color(_x, _y, _x2, _y2, l.col, c_black, c_black, l.col, false);
					break;
					
					case "right":
						draw_rectangle_color(_x, _y, _x2, _y2, c_black, l.col, l.col, c_black, false);
					break;
					
					case "up":
						draw_rectangle_color(_x, _y, _x2, _y2, c_black, c_black, l.col, l.col, false);
					break;
					
					case "down":
						draw_rectangle_color(_x, _y, _x2, _y2, l.col, l.col, c_black, c_black, false);
					break;
				}
			break;
		}
	}
}

shader_reset();
surface_reset_target();


//--------------------------------- LIGHT SURFACE 2 ---------------------------------
surface_set_target(surf_light_2);
draw_clear_alpha(c_black, 0);

gpu_set_blendmode_ext(bm_one, bm_inv_src_alpha);
shader_set(shdBlackToAlphaShape);


//draw lights sequentially
for (var i = 0; i < array_length(lights_to_draw); i++) {
	var l = lights_to_draw[i];
	if (l != undefined && typeof(l.col) == "number" && l.col > 0) {
		switch l.light_type
		{
			case "radial":
				_x = l.col_x - cx + 1;
				_y = l.col_y - cy + 1;
				draw_circle_colour(_x / 2, _y / 2, l.light_radius, l.col, c_black, false);
			break;
			
			case "ellipse":
				draw_ellipse_colour(l.col_x - (l.col_w / 2) - cx + 1, l.col_y - (l.col_h / 2) - cy + 1, l.col_x + (l.col_w / 2) - cx + 1, l.col_y + (l.col_h / 2) - cy + 1, l.col, c_black, false);
			break;
			
			case "ellipse_corner":
				shader_set(shdBlackToAlphaSprite);
				draw_surface_ext(surf_ellipse_corner, l.col_x - cx + 1, l.col_y - cy + 1, l.col_w / ellipse_corner_size, l.col_h / ellipse_corner_size, 0, l.col, 1);
				shader_set(shdBlackToAlphaShape);
			break;
			
			case "rect":
				draw_rectangle_color(l.col_x1 - cx + 1, l.col_y1 - cy + 1, l.col_x2 - cx + 1, l.col_y2 - cy + 1, l.col, l.col, l.col, l.col, false);
			break;
			
			case "rect_grad":
				_x = l.col_x1 - cx + 1;
				_y = l.col_y1 - cy + 1;
				_x2 = l.col_x2 - cx + 1;
				_y2 = l.col_y2 - cy + 1;
				_x /= 2;
				_y /= 2;
				_x2 /= 2;
				_y2 /= 2;
				switch l.col_dir
				{
					case "left":
						draw_rectangle_color(_x, _y, _x2, _y2, l.col, c_black, c_black, l.col, false);
					break;
					
					case "right":
						draw_rectangle_color(_x, _y, _x2, _y2, c_black, l.col, l.col, c_black, false);
					break;
					
					case "up":
						draw_rectangle_color(_x, _y, _x2, _y2, c_black, c_black, l.col, l.col, false);
					break;
					
					case "down":
						draw_rectangle_color(_x, _y, _x2, _y2, l.col, l.col, c_black, c_black, false);
					break;
				}
			break;
		}
	}
}

shader_reset();
surface_reset_target();


//--------------------------------- DARK SURFACE ---------------------------------
surface_set_target(surf_dark);
draw_clear_alpha(c_black, 0);

draw_set_color(#040615);
draw_set_alpha(1 - scene_brightness);
draw_rectangle(0, 0, cw, ch, 0);
draw_set_color(c_white);
draw_set_alpha(1);

gpu_set_blendmode(bm_subtract);
shader_set(shdBlackToAlphaShape);


//draw lights sequentially
for (var i = 0; i < array_length(lights_to_draw); i++) {
	var l = lights_to_draw[i];
	if (l != undefined) {
		//ensure the colour is in fact a colour
		l.col = typeof(l.col) == "number" ? l.col : c_white;
		
		switch lights_to_draw[i].light_type
		{
			case "radial":
				_x = l.col_x - cx + 1;
				_y = l.col_y - cy + 1;
				draw_circle_colour(_x / 2, _y / 2, l.light_radius, l.col, c_black, false);
			break;
			
			case "ellipse":
				draw_ellipse_colour(l.col_x - (l.col_w / 2) - cx + 1, l.col_y - (l.col_h / 2) - cy + 1, l.col_x + (l.col_w / 2) - cx + 1, l.col_y + (l.col_h / 2) - cy + 1, l.col, c_black, false);
			break;
			
			case "ellipse_corner":
				shader_set(shdBlackToAlphaSprite);
				draw_surface_ext(surf_ellipse_corner, l.col_x - cx + 1, l.col_y - cy + 1, l.col_w / ellipse_corner_size, l.col_h / ellipse_corner_size, 0, l.col, 1);
				shader_set(shdBlackToAlphaShape);
			break;
			
			case "rect":
				draw_rectangle_color(l.col_x1 - cx + 1, l.col_y1 - cy + 1, l.col_x2 - cx + 1, l.col_y2 - cy + 1, l.col, l.col, l.col, l.col, false);
			break;
			
			case "rect_grad":
				_x = l.col_x1 - cx + 1;
				_y = l.col_y1 - cy + 1;
				_x2 = l.col_x2 - cx + 1;
				_y2 = l.col_y2 - cy + 1;
				_x /= 2;
				_y /= 2;
				_x2 /= 2;
				_y2 /= 2;
				switch l.col_dir
				{
					case "left":
						draw_rectangle_color(_x, _y, _x2, _y2, l.col, c_black, c_black, l.col, false);
					break;
					
					case "right":
						draw_rectangle_color(_x, _y, _x2, _y2, c_black, l.col, l.col, c_black, false);
					break;
					
					case "up":
						draw_rectangle_color(_x, _y, _x2, _y2, c_black, c_black, l.col, l.col, false);
					break;
					
					case "down":
						draw_rectangle_color(_x, _y, _x2, _y2, l.col, l.col, c_black, c_black, false);
					break;
				}
			break;
		}
	}
}

shader_reset();
surface_reset_target();
draw_set_alpha(1);


//--------------------------------- DRAW ALL SURFACES ---------------------------------
//draw darker surface first
gpu_set_blendmode(bm_normal);
draw_surface_ext(surf_dark, cx - 1, cy - 1, 2, 2, 0, c_white, 1);

gpu_set_blendmode(bm_add);

//draw both lighting surfaces at half opacity (bm_add so 0.5 + 0.5 = 1, renders perfectly)
draw_surface_ext(surf_light_1, cx - 1, cy - 1, 2, 2, 0, c_white, 0.5);
draw_surface_ext(surf_light_2, cx - 1, cy - 1, 2, 2, 0, c_white, 0.5);

gpu_set_blendmode(bm_normal);
lights_to_draw = [];