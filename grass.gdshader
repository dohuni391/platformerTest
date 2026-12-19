shader_type canvas_item;

uniform float start_y: hint_range(0, 1) = 0;
uniform float strength: hint_range(0, 1) = .10;
uniform float curve_scale: hint_range(0, 3) = 1.0;
uniform float speed : hint_range(0, 10) = 2;
uniform float wind_start: hint_range(-1.57, 1.57) = 0;

// NEW: Skew parameter for entity interactions (positive = lean right, negative = lean left)
uniform float skew: hint_range(-1.0, 1.0) = 0.0;

varying vec4 v_color;
varying float world_x;

void vertex() {
    v_color = COLOR;
    world_x = (MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).x;

    // We add abs(skew) to the scale to ensure the vertex bounding box expands 
    // enough to prevent the grass from getting clipped when heavily skewed.
    float scale = (pow(2.0, curve_scale) * strength * 2.0) + abs(skew);
    VERTEX *= 1. + scale;
}

void fragment() {
    // Make sure the fragment scale matches the vertex expansion
    float scale = (pow(2.0, curve_scale) * strength * 2.0) + abs(skew);
    float total_scale = 1.0 + scale;
    
    vec2 local_uv = (UV - REGION_RECT.xy) / REGION_RECT.zw;
    vec2 adjusted_local_uv = (local_uv - 0.5) * total_scale + 0.5;
    
    vec2 wind_uv = adjusted_local_uv;
    
    // 0.0 at the base of the grass, 1.0 at the tip
    float height_factor = 1.0 - wind_uv.y; 
    
	float random_phase = world_x * 0.05;
	
    // Original wind calculation
    float wind_offset = sin(TIME * speed + wind_start + random_phase) * smoothstep(start_y, 1. + start_y, pow(height_factor, 0.5)) * pow((height_factor + 1.0), curve_scale) * strength;
    
    // Skew calculation (we subtract it because moving the UV left makes the texture visually lean right)
    float skew_offset = skew * height_factor;
    
    // Apply both offsets
    wind_uv.x += wind_offset - skew_offset;
    
    if (wind_uv.x < 0.0 || wind_uv.x > 1.0 || wind_uv.y < 0.0 || wind_uv.y > 1.0) {
        discard;
    }
   
    vec2 wind_final_uv = wind_uv * REGION_RECT.zw + REGION_RECT.xy;
    COLOR = texture(TEXTURE, wind_final_uv) * v_color;
}