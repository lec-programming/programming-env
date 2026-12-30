# 이 template을 고치는 사람에게

`lec-programming/programming-env` 자체를 고칠 때 보는 글이다. template으로 만든
사본에서 작업할 때는 지워도 된다.

`AGENTS.md`나 `CLAUDE.md`를 일부러 두지 않는다. template을 쓰면 모든 파일이 학생
저장소로 복사되고, 그러면 학생의 AI 도구가 이 저장소의 유지 규칙을 따르게 된다.

## 범위

- **환경과 뼈대만** 담는다. 강의 예제는 `programming-code`, 교안과 슬라이드는
  `lecture` 저장소에 있다.
- `src/main.c`는 환경이 도는지 보여 주는 예제다. 프로그램을 더 넣지 않는다.
- **C만 쓴다.** 외부 라이브러리도 넣지 않는다.
- 과제의 확인용 입력이나 정답을 넣지 않는다.
- `README.md`는 신입생이 읽는다. "어떻게 돌리는가"까지만 적는다.

## 규약

- **실행 수단은 모두 `Makefile`의 `%.out` 규칙을 거친다.** ▶ 버튼, `F5`, 터미널의
  결과가 같아야 한다.
- 한 폴더에 `main`이 여럿 있어도 된다. 규칙이 `main`이 없는 `.c`만 함께 링크한다.
- 실행 파일은 `*.out`으로 만든다. `.gitignore`가 그것만 걸러낸다.
- `-Wall -Wextra`에서 경고 없이 빌드되어야 한다.
- 컨테이너 정의의 단일 원본은 `compose.yml`과 `Dockerfile`이다.
  `devcontainer.json`에 이미지를 따로 정의하지 않는다.
- `Dockerfile`, `compose.yml`, `Makefile`, `.vscode/`를 바꾸면 `programming-code`에도
  같은 변경을 옮긴다.

## 확인

```sh
docker compose up -d --build
docker compose exec lab make test
```

Codespaces는 x86-64다. Apple Silicon에서 같은 조건으로 보려면
`DOCKER_DEFAULT_PLATFORM=linux/amd64`를 붙여 이미지를 만든다.

## Git

git flow를 쓴다. `develop`에서 `feature/*`를 따고, 한 커밋에는 한 가지 주제만 담는다.
커밋 메시지 제목은 영어 명령형 한 줄이다. 릴리스할 때 `develop`을 `main`에 머지하고
태그를 단다. **학생은 `main`의 내용을 복사해 간다.**
