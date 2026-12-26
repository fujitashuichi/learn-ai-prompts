# AGENTS.md

## プロンプト・SKILL開発の注意点

### パス表記とリンクの境界ルール

- 文章中の相対パスは、その記述があるファイル自身の場所を基準に解決すること。
- 各LLM専用のディレクトリ（`.claude/` 等）及び`.agents`の内部に閉じる参照に限り、相対パスの使用を許可する。

> [!IMPORTANT]
> 相対パスによるリンクは、各LLMディレクトリ内部または `.agents/` 内部に必ず閉じること。
> 境界をまたぐ `../../.agents/` のような相対参照は禁止。
> ファイルの作成・編集・レビュー時にこのルールに違反する記述を見つけた場合は、作業を止めるか完了時に報告すること。

- 可能な例
  - `./references/rules.md`
  - `../assets/example-output-document.md`
  - `.agents/skills/markdown/SKILL.md`
- 不可能な例
  - `../.agents/markdown/SKILL.md`
  - `../.claude/markdown/SKILL.md`
