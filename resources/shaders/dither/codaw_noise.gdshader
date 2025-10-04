shader_type canvas_item;

uniform int quantize_groups : hint_range(1, 8) = 2;

// Next Generation Post Processing in Call of Duty: Advanced Warfare
// Jorge Jimenez (Activision Blizzard)
float noise(in vec2 uv)
{
	const highp vec3 magic = vec3(0.06711056, 0.00583715, 52.9829189);
	return fract(magic.z * fract(dot(uv, magic.xy)));
}

void fragment()
{
	float g = float(quantize_groups);
	float t = noise(SCREEN_UV / SCREEN_PIXEL_SIZE);
	COLOR = (step(t, fract(COLOR * g)) + floor(COLOR * g)) / g;
}
