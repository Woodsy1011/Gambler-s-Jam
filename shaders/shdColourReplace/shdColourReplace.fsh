//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform vec4 u_replaceColour;

void main()
{
	vec4 baseColour = v_vColour * texture2D(gm_BaseTexture, v_vTexcoord);
	
    gl_FragColor = u_replaceColour * vec4(1.0, 1.0, 1.0, baseColour.a);
}