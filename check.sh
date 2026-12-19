#!/usr/bin/env bash
# Check every page and print its slug, one per line. Used by both workflows.
set -euo pipefail
cd "$(dirname "$0")/pages"

slugs=()
for dir in */; do
  slug="${dir%/}"
  [[ "$slug" =~ ^[a-z0-9][a-z0-9-]*$ ]] || { echo "ชื่อหน้า '$slug' ใช้ไม่ได้ ใช้ได้แค่ a-z 0-9 และ -" >&2; exit 1; }
  [ -f "$slug/index.html" ] || { echo "ไม่พบ pages/$slug/index.html" >&2; exit 1; }
  slugs+=("$slug")
done

# Everything here becomes public; spreadsheets usually carry names and phone numbers.
bad="$(find . -mindepth 1 ! -type d ! \( -type f \( -name '*.html' -o -name '*.css' -o -name '*.js' \
  -o -name '*.png' -o -name '*.jpg' -o -name '*.jpeg' -o -name '*.webp' -o -name '*.gif' \
  -o -name '*.svg' -o -name '*.ico' -o -name '*.woff2' \) \))"
[ -z "$bad" ] || { printf 'ไฟล์ชนิดนี้ขึ้นเว็บไม่ได้:\n%s\n' "$bad" >&2; exit 1; }
stray="$(find . -mindepth 1 -maxdepth 1 ! -type d)"
[ -z "$stray" ] || { printf 'ต้องอยู่ใน pages/<ชื่อหน้า>/:\n%s\n' "$stray" >&2; exit 1; }
printf '%s\n' "${slugs[@]}"
