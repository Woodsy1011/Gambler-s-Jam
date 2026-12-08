//These are all functions relating to lights. Although lights are actually drawn in the oLightManager object,
//these functions describe how they are processed and sorted for drawing. They can be called at any time from
//any object. They all take colour, x, and y values to dictate the hue and position they are drawn at.


//draw a circular light somewhere in the room

function draw_light_radial(_colour, _x, _y, _radius) {
	if (instance_exists(oLightManager)) {
		var light = {
			col : _colour,
			col_x : _x / 2,
			col_y : _y / 2,
			light_type : "radial",
			light_radius : _radius,
		}
		
		array_push(oLightManager.lights_to_draw, light);
	}
}


//draw a ellipse light somewhere in the room

function draw_light_ellipse(_colour, _x, _y, _width, _height) {
	if (instance_exists(oLightManager)) {
		var light = {
			col : _colour,
			col_x : _x / 2,
			col_y : _y / 2,
			col_w : _width,
			col_h : _height,
			light_type : "ellipse",
		}
		
		array_push(oLightManager.lights_to_draw, light);
	}
}


//draw one quarter of an ellipse light somewhere in the room
//can be flipped by using negative widths and heights. is essentially ◶

function draw_light_ellipse_corner(_colour, _x, _y, _width, _height) {
	if (instance_exists(oLightManager)) {
		var light = {
			col : _colour,
			col_x : _x / 2,
			col_y : _y / 2,
			col_w : _width,
			col_h : _height,
			light_type : "ellipse_corner",
		}
		
		array_push(oLightManager.lights_to_draw, light);
	}
}


//draw a solid rectangular light somewhere in the room

function draw_light_rect(_colour, _x1, _y1, _x2, _y2) {
	if (instance_exists(oLightManager)) {
		var light = {
			col : _colour,
			col_x1 : _x1 / 2,
			col_y1 : _y1 / 2,
			col_x2 : _x2 / 2,
			col_y2 : _y2 / 2,
			light_type : "rect",
		}
		
		array_push(oLightManager.lights_to_draw, light);
	}
}


//draw a rectangular gradient light somewhere in the room
//direction is a string "up" "left" etc. as in bright -> dark in that direction

function draw_light_rect_grad(_colour, _x1, _y1, _x2, _y2, _direction) {
	if (instance_exists(oLightManager)) {
		var light = {
			col : _colour,
			col_x1 : _x1 / 2,
			col_y1 : _y1 / 2,
			col_x2 : _x2 / 2,
			col_y2 : _y2 / 2,
			col_dir : _direction,
			light_type : "rect_grad",
		}
		
		array_push(oLightManager.lights_to_draw, light);
	}
}

