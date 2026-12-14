#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
swift build
binary="$(swift build --show-bin-path)/room-capacity"
temp_dir="$(mktemp -d)"
trap 'rm -rf "$temp_dir"' EXIT

test "$("$binary" examples/bookings.txt)" = "Minimum rooms: 2"
printf '30 40\n10 20\n20 30\n' > "$temp_dir/adjacent"
test "$("$binary" "$temp_dir/adjacent")" = "Minimum rooms: 1"
touch "$temp_dir/empty"
test "$("$binary" "$temp_dir/empty")" = "Minimum rooms: 0"
printf '5 2\n' > "$temp_dir/invalid"
if "$binary" "$temp_dir/invalid" > "$temp_dir/out" 2> "$temp_dir/err"; then
    echo "Expected invalid input to fail." >&2
    exit 1
fi
test ! -s "$temp_dir/out"
grep -q 'Line 1:' "$temp_dir/err"
echo "All four smoke checks passed."
