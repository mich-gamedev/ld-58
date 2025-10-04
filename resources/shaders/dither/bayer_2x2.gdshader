shader_type canvas_item;

uniform int quantize_groups : hint_range(1, 8) = 2;

const int DITHER_SIZE = 2;
const float DITHER_PATTERN[DITHER_SIZE * DITHER_SIZE] = {
	0.5 / 4.0, 2.5 / 4.0,
	3.5 / 4.0, 1.5 / 4.0 };

void fragment()
{
	ivec2 p = ivec2(SCREEN_UV / SCREEN_PIXEL_SIZE) % ivec2(DITHER_SIZE);
	float g = float(quantize_groups);
	float t = DITHER_PATTERN[p.y * DITHER_SIZE + p.x];
	COLOR = (step(t, fract(COLOR * g)) + floor(COLOR * g)) / g;
}
