#!/usr/bin/env bash
# File Organizer (Ubuntu/Linux)
# Moves files in the target folder into subfolders named after their file extension.
#
# By default (when double-clicked), it organizes the folder where this script lives.
# You can also pass a folder path as an argument.
#
# Usage:
#   ./file_organizer_click.sh
#   ./file_organizer_click.sh /path/to/folder
set -euo pipefail

script_path="$(realpath "$0")"
script_dir="$(dirname "$script_path")"
target_dir="${1:-$script_dir}"

target_dir="$(realpath "$target_dir")"
cd "$target_dir"

# Iterate only files in this directory (not subfolders)
find . -maxdepth 1 -type f -print0 | while IFS= read -r -d '' file; do
  abs="$(realpath "$file")"

  # Don't move the organizer script itself
  if [[ "$abs" == "$script_path" ]]; then
    continue
  fi

  base="$(basename "$file")"

  # Skip files with no extension (and simple dotfiles like ".bashrc")
  if [[ "$base" != *.* ]]; then
    continue
  fi
  if [[ "$base" == .* && "$base" != *.*.* ]]; then
    # ".bashrc" (single leading dot, no other dots) -> treat as no extension
    continue
  fi

  ext=".${base##*.}"
  if [[ "$ext" == "." ]]; then
    continue
  fi

  mkdir -p -- "$ext"

  # Avoid overwriting if a same-named file already exists in the destination
  dest="$ext/$base"
  if [[ -e "$dest" ]]; then
    name="${base%.*}"
    suffix="${base##*.}"
    i=1
    while [[ -e "$ext/${name} (${i}).${suffix}" ]]; do
      i=$((i + 1))
    done
    dest="$ext/${name} (${i}).${suffix}"
  fi

  mv -- "$file" "$dest"
done

echo "Done. Organized files in: $target_dir"
