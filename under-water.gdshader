shader_type spatial;
render_mode blend_add;

uniform vec4 base_color: source_color = vec4(1.0f);
uniform sampler2D base_texture: source_color, filter_nearest;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec4 col = texture(base_texture, UV) * base_color;
	ALBEDO = col.rgb;
	ALPHA = col.a;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
