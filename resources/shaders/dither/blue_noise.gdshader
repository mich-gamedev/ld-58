shader_type canvas_item;

uniform int quantize_groups : hint_range(1, 8) = 2;
uniform sampler2D noise_texture : hint_default_black, repeat_enable;

float noise(in vec2 uv)
{
	vec2 s = vec2(textureSize(noise_texture, 0));
	return texture(noise_texture, uv / s).r;
}

void fragment()
{
	float g = float(quantize_groups);
	float t = noise(SCREEN_UV / SCREEN_PIXEL_SIZE);
	COLOR = (step(t, fract(COLOR * g)) + floor(COLOR * g)) / g;
}
