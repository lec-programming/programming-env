#!/usr/bin/env bash
# 프로그램에 미리 정한 입력을 넣고, 기대한 결과가 나오는지 본다.
#
#   tests/이름.in         키보드로 칠 내용
#   tests/이름.expected   나와야 하는 줄
#
# .expected의 줄이 적힌 순서대로 출력에 들어 있으면 통과다. 입력 안내
# 문구("첫 번째 정수: " 등)까지 적을 필요는 없다.
#
# 실행: make test
set -u

program="$1"
dir="$(dirname "$0")"
output="$(mktemp)"
trap 'rm -f "$output"' EXIT

checks=0
failures=0

for input in "$dir"/*.in; do
    [ -e "$input" ] || { echo "tests/에 .in 파일이 없습니다."; exit 1; }
    name="$(basename "$input" .in)"
    expected="$dir/$name.expected"
    checks=$((checks + 1))

    if [ ! -e "$expected" ]; then
        echo "FAIL  $name ($name.expected 파일이 없습니다)"
        failures=$((failures + 1))
        continue
    fi

    # 끝나지 않는 루프에 걸려도 2초 뒤에 멈추고, 출력도 64KB까지만 받는다.
    timeout 2 "$program" < "$input" 2>&1 | head -c 65536 > "$output"
    status=${PIPESTATUS[0]}

    missing="$(awk '
        { sub(/\r$/, "") }
        FILENAME == ARGV[1] { if ($0 != "") want[++n] = $0; next }
        { while (i < n && (at = index($0, want[i + 1])) > 0) {
              i++
              $0 = substr($0, at + length(want[i]))
          } }
        END { if (i < n) print want[i + 1] }
    ' "$expected" "$output")"

    if [ "$status" -eq 0 ] && [ -z "$missing" ]; then
        echo "ok    $name"
        continue
    fi

    failures=$((failures + 1))
    echo "FAIL  $name"
    case "$status" in
        0) ;;
        124 | 141) echo "      프로그램이 끝나지 않습니다. 루프를 확인하세요." ;;
        *) echo "      프로그램이 오류로 끝났습니다. (종료 코드 $status)" ;;
    esac
    [ -z "$missing" ] || echo "      나와야 하는 줄: $missing"
    echo "      실제 출력:"
    head -n 20 "$output" | sed 's/^/        /'
    echo
done

echo
echo "$checks개 중 $((checks - failures))개 통과"
[ "$failures" -eq 0 ]
