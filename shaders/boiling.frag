// Automatically converted with https://github.com/TheLeerName/ShadertoyToFlixel

#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
uniform float iTime;
#define iChannel0 bitmap
#define texture flixel_texture2D

// end of ShadertoyToFlixel header

uniform float uInterval;   // seconds between random jumps
uniform float uStrength;   // boil distortion amount

float hash(vec2 p)
{
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float noise(vec2 p)
{
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    return mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x), mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x), f.y);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord / iResolution.xy;

    // Ruhhhhhhh jump
    float jump = floor(iTime / max(uInterval, 0.0001));

    float n1 = noise(uv * 6.0 + jump * 13.7);
    float n2 = noise(uv * 6.0 + jump * 42.3);

    vec2 distortion = vec2(n1 - 0.5, n2 - 0.5);
    distortion *= uStrength;

    vec2 boiledUV = uv + distortion;

    vec3 color = texture(iChannel0, boiledUV).rgb;
    fragColor = vec4(color, texture(iChannel0, boiledUV).a);
}


void main()
{
    mainImage(gl_FragColor, openfl_TextureCoordv*openfl_TextureSize);
}