shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
uniform float scale = 100.0;
void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	// Called for every pixel the material is visible on.
	COLOR = textureLod(screen_texture, SCREEN_UV, 0.0);
	vec3 total = vec3(0.0);
	float neighbors = 0.0;
	
	// Define the offsets to check the neighboring pixels
    vec2 offsets[8] = vec2[](vec2(-1, 1), vec2(0, 1), vec2(1, 1), vec2(-1, 0), vec2(1, 0), vec2(-1, -1), vec2(0, -1), vec2(1, -1));
    
    // Check each neighbor to see if any are opaque
    for (int i = 0; i < 8; i++) {
        vec2 neighborUV = SCREEN_UV + offsets[i] * (1.0 / scale);
        vec4 neighborPixel = textureLod(screen_texture, neighborUV, 0.0);
        if (neighborPixel.a > 0.99) {  // Adjust as necessary for 'opaque'
            total += neighborPixel.rgb;
			neighbors += 1.0;
        }
    }
	
	COLOR.rgb = vec3(1.0,1.0,1.0);
	
}

//void light() {
	// Called for every pixel for every light affecting the CanvasItem.
	// Uncomment to replace the default light processing function with this one.
//}
