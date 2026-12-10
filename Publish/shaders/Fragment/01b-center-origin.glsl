// @webshaderlab frag
// Fragment - 01b: 원점을 화면 가운데로 옮기기 (0~1 → -1~1)
// 게임에서 조준점, 비네트, 원형 UI처럼 중심점 기준으로 계산하는 효과는 전부 이 좌표계에서 시작한다.

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord / iResolution.xy;

    // 0~1을 -1~1로 바꾼다.
    // length(p)가 곧 화면 중앙까지의 거리가 되고, 부호로 왼쪽/오른쪽, 위/아래를 바로 알 수 있다.
    // (반대로 -1~1을 0~1로 되돌리는 식은 p * 0.5 + 0.5)
    vec2 p = uv * 2.0 - 1.0;

    // 그냥 출력하면 음수는 색으로 표현할 수 없어서 0(검정)으로 잘린다.
    // 그래서 부호가 있는 값을 눈으로 볼 때는 abs()를 쓰거나 다시 0~1으로 변환해서 본다.
    vec3 col = vec3(abs(p), 0.0);

    // 축 그리기
    // 픽셀 단위로 고정하는 방법은 01d에서 다룬다.
    float axisWidth = 0.004;
    if (abs(p.x) < axisWidth || abs(p.y) < axisWidth) col = vec3(1.0);

    fragColor = vec4(col, 1.0);
}
