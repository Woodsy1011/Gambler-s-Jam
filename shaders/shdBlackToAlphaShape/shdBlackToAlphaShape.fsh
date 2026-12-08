//
// Turns darkness into alpha.
// Full black has alpha of 0, full white has alpha of 1.
// Anything in between creates a smooth gradient.
//
// This shader is specifically for the draw_[shape]() GMS functions.
// It does not take in texture coordinates so it cannot draw sprites accurately,
// however it can draw any shape as those are purely vertex-based.
//

varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float u_steps;

void main()
{
	vec4 baseTexture = v_vColour;
	float alpha = max(baseTexture.r, baseTexture.g);
	alpha = max(alpha, baseTexture.b);
	
	gl_FragColor = vec4(baseTexture.rgb, alpha);
}
