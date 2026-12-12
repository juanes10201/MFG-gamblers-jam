shader_type canvas_item;
render_mode world_vertex_coords;

group_uniforms Squiggle;
/**
 * Noise texture scale
 * By default, the noise texture's size in world coordinates is set by its resolution
*/
uniform vec2 scale = vec2(1.0, 1.0);
uniform float strength = 1.0;
/**
 * Number of squiggle frames per second
*/
uniform float fps = 6.0;
uniform sampler2D noise : filter_linear, repeat_enable;
group_uniforms;

varying vec4 modulate;
varying vec2 noise_uv;


// Amount of hue shift (0.0 to 1.0, where 1.0 = 360° rotation)
uniform float hue_shift = 0.0;

group_uniforms Pixelate;
uniform bool pixelate = false;
uniform float pixel_size : hint_range(1.0, 64.0) = 4.0;
group_uniforms;

vec2 pixelate_uv(vec2 uv, vec2 tex_size) {
	vec2 grid = tex_size / pixel_size;
	return (floor(uv * grid) + 0.5) / grid;
}



// Converts RGB to HSV color space
vec3 rgb_to_hsv(vec3 color_rgb) {
    vec4 k = vec4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
    vec4 p = mix(vec4(color_rgb.bg, k.wz), vec4(color_rgb.gb, k.xy), step(color_rgb.b, color_rgb.g));
    vec4 q = mix(vec4(p.xyw, color_rgb.r), vec4(color_rgb.r, p.yzx), step(p.x, color_rgb.r));

    float d = q.x - min(q.w, q.y);
    float e = 1e-10;

    return vec3(
        abs(q.z + (q.w - q.y) / (6.0 * d + e)),
        d / (q.x + e),
        q.x
    );
}

// Converts HSV back to RGB
vec3 hsv_to_rgb(vec3 color_hsv) {
    vec3 rgb = clamp(
        abs(mod(color_hsv.x * 6.0 + vec3(0.0, 4.0, 2.0), 6.0) - 3.0) - 1.0,
        0.0,
        1.0
    );
    return color_hsv.z * mix(vec3(1.0), rgb, color_hsv.y);
}

// Applies hue shifting via HSV conversion
vec4 apply_hue_shift(vec2 uv_coords, vec4 Color, float shift_amount) {
    vec4 base_color = Color;
    vec3 hsv = rgb_to_hsv(base_color.rgb);
    hsv.x = mod(hsv.x + shift_amount, 1.0); // wrap hue in [0,1]
    vec3 shifted_rgb = hsv_to_rgb(hsv);
    return vec4(shifted_rgb, base_color.a);
}

void vertex() {
	modulate = COLOR;
	
	// Use world coordinates for scale-independent squiggles, offset by position to keep pattern attached to object
	noise_uv = (VERTEX - MODEL_MATRIX[3].xy) / (vec2(textureSize(noise, 0)) * scale);
}

// Use irrational constants for unique squiggles every frame
#define offset_multiplier vec2(PI, E)

void fragment() {
		vec2 noise_offset = vec2(floor(TIME * fps)) * offset_multiplier;
	float noise_sample = texture(noise, noise_uv + noise_offset).r * 4.0 * PI;
	vec2 direction = vec2(cos(noise_sample), sin(noise_sample));

	vec2 tex_size = vec2(textureSize(TEXTURE, 0));

	vec2 base_uv = pixelate ? pixelate_uv(UV, tex_size) : UV;
	vec2 squiggle_uv = base_uv + direction * strength * 0.005;
	if (pixelate) {
		squiggle_uv = pixelate_uv(squiggle_uv, tex_size);
	}

	COLOR = texture(TEXTURE, squiggle_uv) * modulate;
	COLOR = apply_hue_shift(UV, COLOR, hue_shift);
}