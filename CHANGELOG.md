# Changelog

이 저장소(C 실습 환경 template)의 변경 기록. 형식은
[Keep a Changelog](https://keepachangelog.com/ko/1.1.0/)를 따르고,
버전은 [유의적 버전](https://semver.org/lang/ko/)을 따른다.

## [Unreleased]

`algorithm-env` v1.0.3을 신입생의 C 실습에 맞게 고쳤다.

### Added

- 실습 컨테이너: `debian:trixie-slim`에 gcc 14.2, gdb, make, git
- Codespaces 설정과 VS Code의 실행(▶), 디버그(`F5`), 테스트 작업
- 입력 파일과 기대 결과를 비교하는 `make test`

### Changed

- Python을 뺐다.
- 한 폴더에 `main`이 있는 파일을 여러 개 둘 수 있다.
- 옆 파일이나 헤더를 고쳐도 다시 빌드한다.
- 실행용과 디버그용 빌드를 `*.out` 하나로 합쳤다.
- 터미널에서 한글을 입력할 수 있게 `LANG`을 UTF-8로 두었다.
- C/C++ Extension Pack을 설치하겠냐고 묻지 않게 했다.
