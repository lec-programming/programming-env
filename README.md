# programming-env

2027-1 **고급프로그래밍**(SIT1001-01)의 **C 실습 환경 template**입니다. C 컴파일러가
들어 있는 컨테이너와, 그것이 실제로 도는지 보여 주는 작은 프로그램 하나가 들어
있습니다.

- 강의 자료: [lec-programming.github.io/lecture](https://lec-programming.github.io/lecture/)
- 강의 예제 코드: [lec-programming/programming-code](https://github.com/lec-programming/programming-code)

## 언제 쓰나

이 저장소는 **새 저장소의 출발점**입니다. 사본을 만들어 거기서 작업하세요.

- 수업에서 배운 것을 직접 쳐 볼 때
- **과제**를 낼 때

수업에서 다루는 예제 코드는 여기가 아니라 `programming-code`에 있습니다.

## 준비물

**GitHub 계정과 브라우저만 있으면 됩니다.** 컴파일러는 컨테이너 안에 들어 있어 따로
설치하지 않습니다.

## 시작하기: Codespaces

1. 이 저장소 위쪽의 **Use this template** → **Create a new repository**
2. 저장소 이름을 정합니다. (예: `c-practice`, `c-hw1`)
3. 만들어진 **내 저장소**에서 **Code** → **Codespaces** 탭
4. **Create codespace on main**

처음에는 몇 분 걸립니다. 브라우저에 VS Code가 뜨면 준비가 끝난 것입니다. 아래쪽
터미널이 곧 컨테이너 안입니다.

다 썼으면 [github.com/codespaces](https://github.com/codespaces)에서 **Stop
codespace**를 누르세요. 켜 둔 시간만큼 무료 사용량이 줄어듭니다.

## 실행하기

`src/main.c`를 열고 오른쪽 위의 **▶ 버튼**을 누릅니다. 터미널에서는 이렇게 합니다.

- 실행

```sh
make run
```

- 결과 (3과 5를 입력했을 때)

```console
gcc -std=c17 -Wall -Wextra -g -o src/main.out src/main.c  -lm
첫 번째 정수: 3
두 번째 정수: 5
합: 8
```

| 하고 싶은 것 | 편집기 | 터미널 |
| --- | --- | --- |
| 열려 있는 파일 실행 | **▶ 버튼** | `make src/이름.out && ./src/이름.out` |
| `src/main.c` 실행 | `Ctrl/Cmd + Shift + B` | `make run` |
| 한 줄씩 멈춰 보기 (디버그) | `F5` | |
| 테스트 | 명령 팔레트 → **Tasks: Run Test Task** | `make test` |
| 실행 파일 정리 | | `make clean` |

프로그램이 끝나지 않으면 터미널에서 `Ctrl + C`를 누릅니다.

## 새 파일 만들기

`src`에 `.c` 파일을 새로 만들고 ▶ 버튼을 누르면 됩니다.

- 한 폴더에 `main`이 있는 파일을 여러 개 두어도 됩니다. 누른 파일만 실행됩니다.
- `main`이 없는 `.c` 파일은 같은 폴더의 프로그램과 함께 묶입니다. 함수를 다른 파일로
  나눌 때 씁니다.
- **파일과 폴더 이름에 빈칸을 넣지 마세요.** 빌드가 되지 않습니다.

## 테스트

`make test`는 `src/main.c`에 미리 적어 둔 입력을 넣고 결과를 확인합니다.

- 결과

```console
ok    01-basic
ok    02-negative

2개 중 2개 통과
```

테스트 하나는 파일 두 개입니다.

| 파일 | 내용 |
| --- | --- |
| `tests/01-basic.in` | 키보드로 칠 내용 |
| `tests/01-basic.expected` | 나와야 하는 줄. 입력 안내 문구는 적지 않아도 됩니다 |

## 자기 코드로 바꾸기

`src/main.c`와 `tests`의 `.in`, `.expected` 파일은 환경이 도는지 보여 주는
예제입니다. 자기 것으로 바꾸고, 이 `README.md`도 자기 프로그램 설명으로 고쳐 쓰세요.

## 내 컴퓨터에서 하기 (선택)

Git과 Docker가 필요합니다. 내 저장소를 먼저 만든 뒤 클론합니다.

```sh
git clone https://github.com/<본인 계정>/<내 저장소>.git
cd <내 저장소>
docker compose up -d
docker compose exec lab bash
```

VS Code를 쓴다면 Dev Containers 확장의 **Reopen in Container**를 골라도 됩니다. 다
썼으면 `docker compose down`으로 정리합니다. 코드는 그대로 남습니다.

이 template을 고치는 방법은 [CONTRIBUTING.md](CONTRIBUTING.md), 바뀐 내용은
[CHANGELOG.md](CHANGELOG.md) 참고
