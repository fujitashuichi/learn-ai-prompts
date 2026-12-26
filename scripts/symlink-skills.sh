#!/bin/sh
set -eu

export MSYS=winsymlinks:nativestrict # for Windows

SRC_DIR="$1"      # ex) ".agents/skills"
TARGET_DIRS="$2"  # ex) ".claude/skills"

for target_base in $TARGET_DIRS; do
  mkdir -p "$target_base"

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
    ln -sfn "../../$SRC_DIR/$name" "$target_base/$name"
  done
done
