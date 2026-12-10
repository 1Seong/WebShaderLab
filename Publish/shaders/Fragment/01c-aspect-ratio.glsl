// @webshaderlab frag
// Fragment 01c: 종횡비 보정
// 쿨다운 링, 조준 원, 충격파 링처럼 원 효과가 일정하게 보이려면 꼭 필요하다.

// 보정 스위치
const bool FIX_ASPECT = true;

const vec3 BG_COLOR   = vec3(0.06, 0.07, 0.12);
const vec3 RING_COLOR = vec3(1.00, 0.72, 0.30);

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 p;
    if (FIX_ASPECT)
    {
        // 세로 길이(iResolution.y) 하나로 x와 y를 모두 나눈다. 즉 세로 기준.
        // y는 -1~1, x는 -종횡비~+종횡비 (16:9 화면이면 약 -1.78~1.78).
        p = (2.0 * fragCoord - iResolution.xy) / iResolution.y;
    }
    else
    {
        vec2 uv = fragCoord / iResolution.xy;
        p = uv * 2.0 - 1.0;
    }

    // 중심에서의 거리.
    float dist = length(p);
    float radius = 0.6;

    vec3 col = BG_COLOR;
    if (dist < radius) col = RING_COLOR;

    fragColor = vec4(col, 1.0);
}
