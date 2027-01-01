shader_type spatial;

uniform vec3 color : source_color = vec3(.5);

uniform float hitStun = 0;
void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	// Called for every pixel the material is visible on.
	vec3 fin = mix(color, vec3(4.0), hitStun);
	ALBEDO = fin;
	
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
