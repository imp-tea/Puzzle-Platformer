shader_type canvas_item;

uniform sampler2D last_frame : filter_nearest;
uniform vec2 scale;
uniform bool first_frame = true;

const float k = 0.05;
const float damp = 0.99;
void fragment() {
	if (first_frame) {
		COLOR = texture(TEXTURE, UV);
		//COLOR = vec4(0.5, 0.5, 0.5, 1.0);
	} else {
		vec4 last_color = texture(last_frame, UV);
		
		float pos = (last_color.r - 0.5)/10.0;
		float vel = (last_color.g - 0.5)/10.0;
		
		vec2 offsets[8] = vec2[](vec2(0, 1), vec2(-1, 0), vec2(1, 0), vec2(0, -1), vec2(1, 1), vec2(-1, 1), vec2(1, -1), vec2(-1, -1));
		//COLOR = last_color;
		float force = pos*k*-1.0;
		
        for (int i = 0; i < 8; i++) {
            vec2 neighborUV = UV + vec2(offsets[i].x * scale.x, offsets[i].y * scale.y)*TEXTURE_PIXEL_SIZE;
            vec4 neighborPixel = texture(last_frame, neighborUV);
			if (neighborPixel.r + neighborPixel.g + neighborPixel.b > 1.0) {
				float neighbor_pos = (neighborPixel.r - 0.5)/10.0;
				float neighbor_vel = (neighborPixel.g - 0.5)/10.0;
				float scaler = 0.70710678;
				if (abs(offsets[i].x)+abs(offsets[i].y) > 1.9) {
					scaler = 0.447214595;
				}
	            force += (neighbor_pos - pos)*k*scaler;
			}
			
        }
		vel += force;
		pos += vel;
		vel = vel * damp;
		COLOR = vec4(pos, vel, pos, 0.05)*10.0 + vec4(0.5);
		
	}
	//COLOR = texture(TEXTURE, UV);
}

