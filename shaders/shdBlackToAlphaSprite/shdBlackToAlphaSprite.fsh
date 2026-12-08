//
// Turns darkness into alpha.
// Full black has alpha of 0, full white has alpha of 1.
// Anything in between creates a smooth gradient.
//
// This shader works for most draw_() GMS function, such as draw_sprite(),
// however it doesn't work for some draw_[shape]() functions like draw_circle(),
// as those don't supply a texture coordinate which this shader needs to draw sprites.
//

varying vec2 v_vTexcoord;
varying vec4 v_vColour;

void main()
{
	vec4 baseTexture = v_vColour * texture2D(gm_BaseTexture, v_vTexcoord);
	float alpha = max(baseTexture.r, baseTexture.g);
	alpha = max(alpha, baseTexture.b);
	
    gl_FragColor = vec4(baseTexture.rgb, alpha);
}