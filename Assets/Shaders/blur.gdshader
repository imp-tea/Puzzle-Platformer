shader_type canvas_item;

uniform sampler2D last_frame : filter_nearest;

void fragment() {
	COLOR = texture(TEXTURE, UV);
	if (texture(TEXTURE, UV).a > 0.9) {
		COLOR = texture(last_frame, SCREEN_UV)*0.9;
	}
	COLOR.gb = COLOR.gb + 0.1;
}