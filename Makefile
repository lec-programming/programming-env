# 빌드와 테스트를 한 단어로 돌리기 위한 Makefile.
# 컨테이너 안에서 실행한다 (Codespaces 터미널이 곧 컨테이너 안이다).
#
#   make run     src/main.c를 빌드하고 실행
#   make test    tests/의 입력을 넣어 보고 결과를 비교
#   make clean   만든 실행 파일 정리
#
# 다른 파일은 `make src/파일이름.out`으로 빌드한다.
# 실행 파일은 `*.out`으로 만든다. .gitignore가 그것만 걸러낸다.

CC = gcc
# -g는 디버그 정보, -lm은 math.h의 함수(sqrt, pow 등)를 쓰기 위한 것이다.
CFLAGS ?= -std=c17 -Wall -Wextra -g
LDLIBS ?= -lm

.PHONY: all run test clean

all: src/main.out

run: src/main.out
	@./src/main.out

test: src/main.out
	@bash tests/run.sh ./src/main.out

# 파일 하나를 그 자리에서 빌드한다. ▶ 버튼과 F5도 이 규칙을 부른다.
#
# 같은 폴더의 .c 가운데 main이 없는 것만 함께 링크한다. 그래서 한 폴더에
# 연습 파일을 여러 개 두어도 되고, 함수를 옆 파일에 나눠 두어도 된다.
# 옆 파일이나 헤더를 고쳐도 다시 빌드되도록 폴더의 .c와 .h를 모두 지켜본다.
MAIN_PATTERN := ^[[:space:]]*(int|void)?[[:space:]]*main[[:space:]]*\(
.SECONDEXPANSION:
%.out: %.c $$(wildcard $$(@D)/*.c $$(@D)/*.h)
	$(CC) $(CFLAGS) -o $@ $< $(filter-out $< ./$<,$(shell grep -LE '$(MAIN_PATTERN)' $(wildcard $(@D)/*.c))) $(LDLIBS)

clean:
	find . -name '*.out' -type f -delete
