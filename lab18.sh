#!/usr/bin/env bash

set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Ошибка: нужно указать ровно один аргумент — путь к каталогу." >&2
  exit 1
fi

target_dir=$1

if [[ ! -d "$target_dir" ]]; then
  echo "Ошибка: '$target_dir' не является каталогом или не существует." >&2
  exit 1
fi

processed=0

while IFS= read -r -d '' file; do
  sed -i 's|\\|/|g' "$file"
  processed=$((processed + 1))
done < <(find "$target_dir" -type f -name 'Makefile*' -print0)

echo "Обработка завершена. Изменено файлов: $processed."
