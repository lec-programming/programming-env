# syntax=docker/dockerfile:1
# 실습 컨테이너. C 프로그램을 만들고 돌리는 데 필요한 것만 담는다.
#
# 소스는 이미지에 굽지 않는다. compose.yml이 저장소 폴더를 /work에 바인드
# 마운트하므로, 코드는 편집기로 고치고 실행만 여기서 한다.
FROM debian:trixie-slim

# build-essential: gcc · make와 표준 라이브러리 헤더
# gdb: 한 줄씩 멈춰 가며 변수를 들여다볼 때
# git, less: Codespaces 터미널에서 저장소를 다루려면 컨테이너 안에도 있어야 한다
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       build-essential gdb git less ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# 터미널에서 한글을 입력하고 지울 때 글자가 깨지지 않게 한다.
ENV LANG=C.UTF-8

# 마운트한 폴더는 주인이 root가 아니라서 git이 거부한다. 이 폴더만 믿게 한다.
RUN git config --system --add safe.directory /work

WORKDIR /work
