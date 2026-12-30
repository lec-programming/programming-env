/* 두 정수를 입력받아 합을 출력한다. 환경이 도는지 확인하는 예제다. */
#include <stdio.h>

int main(void) {
    int a = 0;
    int b = 0;

    printf("첫 번째 정수: ");
    scanf("%d", &a);
    printf("두 번째 정수: ");
    scanf("%d", &b);

    printf("합: %d\n", a + b);
    return 0;
}
