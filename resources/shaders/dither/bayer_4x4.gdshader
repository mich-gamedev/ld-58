shader_type canvas_item;

uniform int quantize_groups : hint_range(1, 8) = 2;

const int DITHER_SIZE = 4;
const float DITHER_PATTERN[DITHER_SIZE * DITHER_SIZE] = {
     0.5 / 16.0,  8.5 / 16.0,  2.5 / 16.0, 10.5 / 16.0,
    12.5 / 16.0,  4.5 / 16.0, 14.5 / 16.0,  6.5 / 16.0,
     3.5 / 16.0, 11.5 / 16.0,  1.5 / 16.0,  9.5 / 16.0,
    15.5 / 16.0,  7.5 / 16.0, 13.5 / 16.0,  5.5 / 16.0 };

void fragment()
{
	ivec2 p = ivec2(SCREEN_UV / SCREEN_PIXEL_SIZE) % ivec2(DITHER_SIZE);
	float g = float(quantize_groups);
	float t = DITHER_PATTERN[p.y * DITHER_SIZE + p.x];
	COLOR = (step(t, fract(COLOR * g)) + floor(COLOR * g)) / g;
}
