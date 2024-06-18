shader_type canvas_item;

uniform sampler2D last_frame : filter_nearest;
uniform vec2 scale;
uniform bool first_frame = true;

void fragment() {
	if (first_frame) {
		COLOR = texture(TEXTURE, UV);
	} else {
		vec4 last_color = texture(last_frame, UV);
		vec2 offsets[8] = vec2[](vec2(0, 1), vec2(-1, 0), vec2(1, 0), vec2(0, -1), vec2(1, 1), vec2(-1, 1), vec2(1, -1), vec2(-1, -1));
		//COLOR = last_color;
		int neighbors = 0;
        for (int i = 0; i < 8; i++) {
            vec2 neighborUV = UV + vec2(offsets[i].x * scale.x, offsets[i].y * scale.y)*TEXTURE_PIXEL_SIZE;
            vec4 neighborPixel = texture(last_frame, neighborUV);
            if (neighborPixel.r > 0.5) {
                neighbors++;
            }
        }
		if (neighbors > 3 || neighbors < 2) {
			COLOR = vec4(vec3(0.0), 1.0);
		}
		else if (neighbors == 3) {
			COLOR = vec4(1.0);
		}
		else {
			if (last_color.r < 0.5) {
				COLOR = vec4(0.0, 0.0, 0.0, 1.0);
			} else {
				COLOR = vec4(1.0);
			}
		}
	}
}

