shader_type canvas_item;

uniform float progress = 1.0; // 1.0 = full circle
uniform vec4 color_fill = vec4(0.0, 1.0, 0.0, 1.0);
uniform vec4 color_bg = vec4(0.2, 0.2, 0.2, 1.0);

void fragment() {
    // UV from 0..1
    vec2 uv = UV - vec2(0.5);

    float angle = atan(uv.y, uv.x); // -pi..pi
    float t = (angle + 3.14159265) / (2.0 * 3.14159265); // normalize 0..1

    float radius = length(uv);

    // Circle radius 0.5 (you can tweak)
    if (radius <= 0.5 && t <= progress) {
        COLOR = color_fill;
    } else {
        COLOR = color_bg;
    }
}
