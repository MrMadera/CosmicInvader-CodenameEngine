#pragma header
vec2 uv = openfl_TextureCoordv.xy;
vec2 fragCoord = openfl_TextureCoordv * openfl_TextureSize;
vec2 iResolution = openfl_TextureSize;
uniform float iTime;
uniform float amount;
#define iChannel0 bitmap
#define texture flixel_texture2D
#define fragColor gl_FragColor
#define mainImage main

//// COLORS ////

const vec3 WHITE = vec3(1.0, 1.0, 1.0);
const vec3 BLACK = vec3(0.0, 0.0, 0.0);

///// NOISE /////

float hash(float n) {
    return fract(sin(n) * 75728.5453123);
}

float noise(in vec2 x) {
    vec2 p = floor(x);
    vec2 f = fract(x);
    f = f * f * (3.0 - 2.0 * f);
    float n = p.x + p.y * 57.0;
    return mix(
        mix(hash(n + 0.0), hash(n + 1.0), f.x),
        mix(hash(n + 57.0), hash(n + 58.0), f.x),
        f.y
    );
}

////// FBM ////// 

mat2 m = mat2(0.6, 0.6, -0.6, 0.8);
float fbm(vec2 p) {
    float f = 0.0;
    f += 0.5000 * noise(p); p *= m * 2.02;
    f += 0.2500 * noise(p); p *= m * 2.03;
    f += 0.1250 * noise(p); p *= m * 2.01;
    f += 0.0625 * noise(p); p *= m * 2.04;
    f /= 0.9375;
    return f;
}

void mainImage() {
    // pixel ratio
    vec2 uv = fragCoord.xy / iResolution.xy;  
    vec2 p = -1.0 + 2.0 * uv;
    p.x *= iResolution.x / iResolution.y;

    // domains
    float r = sqrt(dot(p, p)); 
    float a = cos(p.y * p.x);  

    // distortion
    float f = fbm(5.0 * p);
    a += fbm(vec2(1.9 - p.x, 0.9 * iTime + p.y));
    a += fbm(0.4 * p);
    r += fbm(2.9 * p);

    // grayscale color pattern
    float ff = 1.0 - smoothstep(-0.4, 1.1, noise(vec2(0.5 * a, 3.3 * a)));
    float intensity = ff;

    intensity += (1.0 - smoothstep(0.0, 2.8, r)) * 0.5;
    intensity -= (1.0 - smoothstep(0.3, 0.5, fbm(vec2(1.0, 40.0 * a)))) * 0.5;
    intensity += (1.0 - smoothstep(2.0, 2.9, a * 1.5)) * 0.5;

    intensity = clamp(intensity, 0.0, 1.0);

    vec3 col = mix(BLACK, WHITE, intensity);

    fragColor = vec4(col, 1.0) * amount;
}
