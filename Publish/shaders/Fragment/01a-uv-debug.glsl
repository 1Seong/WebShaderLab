// @webshaderlab frag
// Fragment 01a: 픽셀 좌표를 uv로 바꾸고, uv를 색으로 찍어 보기
// 게임에서: 셰이더 디버깅의 첫 번째 습관. Unity에서도 "UV가 제대로 들어오나?"를 볼 때 똑같이 uv를 색으로 출력한다.

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // fragCoord는 지금 칠하는 픽셀의 위치. 단위는 픽셀이고 원점은 왼쪽 아래.
    // 값은 정수가 아니라 0.5, 1.5, 2.5 ...로 들어온다(그 칸의 가운데에서 계산하므로).
    // 해상도로 나눠서 0~1 정규화.
    vec2 uv = fragCoord / iResolution.xy; // vec2끼리의 나눗셈은 성분별

    // uv를 그대로 색으로 내보낸다. R = x, G = y, B = 0.
    fragColor = vec4(uv, 0.0, 1.0);
}
