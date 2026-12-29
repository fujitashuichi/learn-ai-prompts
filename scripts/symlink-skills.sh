#!/bin/sh
set -eu

export MSYS=winsymlinks:nativestrict # for Windows

SRC_DIR="$1"      # ex) ".agents/skills"
TARGET_DIRS="$2"  # ex) ".claude/skills"

ABS_SRC_DIR=$(realpath "$SRC_DIR")

for target_base in $TARGET_DIRS; do
  mkdir -p "$target_base"

  ABS_TARGET_BASE=$(realpath "$target_base")

  # リンク切れを削除
  for link in "$target_base"/*; do
    if [ -L "$link" ] && [ ! -e "$link" ]; then
      rm -f "$link"
    fi
  done

  # 実体ディレクトリを走査してリンク作成
  for dir in "$SRC_DIR"/*/; do
    [ -d "$dir" ] || continue
    name=$(basename "$dir")

    rel_path=$(realpath --relative-to="$ABS_TARGET_BASE" "$dir")
    ln -sfn "$rel_path" "$target_base/$name"
  done
done
