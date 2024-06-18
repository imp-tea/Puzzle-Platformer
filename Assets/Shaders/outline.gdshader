shader_type canvas_item;

uniform bool is_active = false;

void fragment(){
	COLOR = texture(TEXTURE, UV);
	
	if (is_active) {
		vec4 currentPixel = texture(TEXTURE, UV);
	    
	    // Check if the current pixel is completely transparent
	    //if (currentPixel.a == 0.0) {
	        // Define the offsets to check the neighboring pixels
	        vec2 offsets[4] = vec2[](vec2(0, 1), vec2(-1, 0), vec2(1, 0), vec2(0, -1));
	        if (texture(TEXTURE, UV).a < 0.5) {
				// Check each neighbor to see if any are opaque
		        for (int i = 0; i < 4; i++) {
		            vec2 neighborUV = UV + offsets[i] * TEXTURE_PIXEL_SIZE;
		            vec4 neighborPixel = texture(TEXTURE, neighborUV);
		            if (neighborPixel.a > 0.9) {  // Adjust as necessary for 'opaque'
						COLOR = vec4(1.0);
		            }
		        }
			}
	        
	    //}
	}
}