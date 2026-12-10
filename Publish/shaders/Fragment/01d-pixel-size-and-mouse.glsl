// @webshaderlab frag
// Fragment 01d: 픽셀 크기 알기, 마우스 좌표를 같은 공간으로 옮기기

const vec3 BG_COLOR     = vec3(0.06, 0.07, 0.12);
const vec3 RING_COLOR   = vec3(1.00, 0.72, 0.30);   
const vec3 CURSOR_COLOR = vec3(0.55, 0.85, 1.00);

const float RING_RADIUS    = 0.6;
const float RING_PIXELS    = 2.0;    // 링 두께를 픽셀 수로 정한다
const float CURSOR_RADIUS  = 0.05;

vec2 toScreenSpace(vec2 pixel)
{
    return (2.0 * pixel - iResolution.xy) / iResolution.y;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 p = toScreenSpace(fragCoord);

    //   이 좌표계에서 픽셀 하나의 크기
    //   p의 세로 크기가 2 이므로 2/(세로 픽셀 개수)
    float pixelSize = 2.0 / iResolution.y;

    vec3 col = BG_COLOR;

    vec2 mouse = toScreenSpace(iMouse.xy);
    if (length(p - mouse) < CURSOR_RADIUS) col = CURSOR_COLOR;

    float distToRing = abs(length(p) - RING_RADIUS);
    if (distToRing < RING_PIXELS * pixelSize * 0.5)
    {     
        col = RING_COLOR;
        if(length(mouse) < RING_RADIUS) col = CURSOR_COLOR;
    }
    fragColor = vec4(col, 1.0);
}