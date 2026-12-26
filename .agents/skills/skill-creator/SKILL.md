---
name: skill-creator
description: >
  要件から Agent Skills 用の SKILL.md と関連ファイルを作成・更新する。
  「スキルを作って」「SKILL.md にまとめて」「手順を skill 化」などと言われたときに使う。
---

# SKILL 作成手順

## 実行手順

> [!IMPORTANT]
> 個別LLMの他に、`.agents/skills`ディレクトリで汎用SKILLを配布している。
> 作業時には「どのLLM用のSKILLが対象か（あるいは汎用か）」を確認すること。

1. ユーザーから新しいスキルの要件と手順をヒアリングする
2. `.agents/skills/markdown/SKILL.md`を読み込み、ルールを確認する
3. 読み込んだルールに従い、必要なファイルを作成・更新する

## ディレクトリ構成

共用SKILLは `.agents/skills/<skill-name>/` に作成。
各LLMのSKILLは `.claude/skills/<skill-name>` のように作成。

- `SKILL.md` （必須）
- `references/`（任意：詳細仕様やチェックリスト。本文から参照されたときのみ読む）
- `scripts/`（任意：検証・整形などの実行スクリプト）
- `assets/`（任意：出力テンプレート）

原則1階層とする。分類がある場合は、`references/example-skill-creation.md`のようにプレフィックスを用いて分類する。

## リンク表記

参照ファイルおよびURLへのリンクは、`[description or filename](./references/rules.md)`のように記述する。

## 作成手順

### 1. 要件を確定する
- スキル名（小文字英数字とハイフンのみ・最大64文字・親ディレクトリ名と一致）
- 起動条件・キーワード（`description` に含める。最大1024文字）
- 入力・出力フォーマット、禁止事項（副作用の有無）
- 配置スコープ（個人用 `~/.claude/skills/` / プロジェクト共有 `.claude/skills/` など）

### 2. 最小構成で SKILL.md を書く
- 1行目は必ず `---` から始める
- まずは `name` と `description` だけを入れ、オプション項目は必要になったときだけ足す
- 本文は手順・出力例・NG条件を短く箇条書きでまとめる

### 3. コンテキスト肥大化を防ぐ
- 長い規約や表は `references/` に逃がし、本文にリンクを置く
- 決定論的な処理（計算・バリデーション）は `scripts/` に切り出す

### 4. 検証する
- 発火しそうな依頼文と、発火させたくない依頼文の両方で挙動を確認する
- 仕様チェッカーが使える環境ならバリデーションを実行する

## 注意事項

- プロジェクト固有の ID やパスを安易にハードコードしない（汎用化するなら設定ファイルへ分離）
- ツール制限が必要な場合は `allowed-tools`（事前承認）ではなく `disallowed-tools` や権限設定を使う
