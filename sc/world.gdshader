shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture, filter_linear;
uniform float brightness = 1.2;
uniform float grain_amount = 0.25;
uniform float grain_size = 2.0;
uniform float line_strength = 0.1;

void fragment() {
	vec3 col = texture(screen_tex, SCREEN_UV).rgb;

	// greyish night vision
	float grey = pow(dot(col, vec3(0.3, 0.6, 0.1)), 0.6) * brightness;
	col = vec3(grey * 0.95, grey, grey * 0.97);

	// streaky grain
	vec2 p = floor(FRAGCOORD.xy / vec2(grain_size * 3.0, grain_size));
	p += floor(fract(TIME) * 30.0) * 17.0;
	float noise = fract(sin(dot(p, vec2(12.99, 78.23))) * 43758.55);
	col += (noise - 0.5) * grain_amount;

	// a few faint TV lines
	col *= 1.0 - line_strength * step(0.5, fract(UV.y * 90.0));

	// strong vignette
	col *= 1.0 - smoothstep(0.15, 0.7, distance(UV, vec2(0.5)));

	COLOR = vec4(col, 1.0);
}