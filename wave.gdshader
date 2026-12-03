shader_type spatial;
uniform float steepness: hint_range(0,1) = 0.5;
uniform vec3 color: source_color;
uniform float sampling_distance = 0.01;

vec3 gerstner(vec2 pos, vec2 direction, float amplitude,float  frequency) {
	direction = normalize(direction);
	float phase = (TIME + dot(direction, pos)* frequency);
	vec3 displacement;
	displacement.y = sin(phase) + amplitude;
	displacement.xz = direction * cos(phase) * steepness;
	
	return displacement;
}

vec3 wave(vec2 pos){
	vec3 displacement = gerstner(pos, vec2(1,0),1.0, 1.0);
	displacement += gerstner(pos, vec2(0,1),0.3, 1.0);
	return displacement;
}


void vertex() {
	vec3 pos = VERTEX.xyz;
VERTEX += wave(pos.xz);

vec3 fwd_pos = pos +  vec3(0,0,-1)*sampling_distance;
vec3 left_pos = pos +  vec3(-1,0,0)*sampling_distance;

vec3 wave_fwd = wave(fwd_pos.xz);
vec3 wave_left = wave(left_pos.xz);

}

void fragment() {
	ALBEDO = color;
	ROUGHNESS = 0.01;
}
