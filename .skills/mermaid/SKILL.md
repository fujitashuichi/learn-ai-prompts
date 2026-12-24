---
name: mermaid
description: >
  Mermaid記法の図（フローチャート、シーケンス図など）を作成・編集・修正する。
  「図にして」「フローチャートを書いて」「シーケンス図を作って」「Mermaidのエラーを直して」などと言われたときや、
  `.mmd`ファイル・Markdown内の`mermaid`ブロックを編集するときに使う。
---

# Mermaid 図の作成手順

## 実行手順

1. 図にする対象（処理、登場人物、分岐条件）と出力先を依頼内容から特定する
2. 下記の「図の種類の選択」に従い、図の種類を決める
3. [references/rules.md](references/rules.md)を読み込み、構文ルールを確認する
4. 下記の「記述例」から、該当する例だけを読み込む
5. ルールに従って図を作成・編集する
6. `references/rules.md`の「出力前のセルフチェック」を実施し、違反があれば修正してから出力する

既存の図を編集する場合は、依頼された箇所と構文エラーだけを変更し、ノードIDや図の向きは維持する。

## 図の種類の選択

ユーザーが種類を指定した場合は、その指定を優先する。

- 処理の流れ、条件分岐、構成要素の関係: `flowchart`
- 複数の登場人物やシステム間の、時系列のやり取り: `sequenceDiagram`
- 上記で表現できない場合: 内容に適したMermaidの図を選び、「共通の構文エラー防止ルール」のうち該当するものを適用する

## 出力形式

- 指示がない場合: Markdownの`mermaid`コードブロックで出力する
- `.mmd`ファイルを指定された場合: コードブロックで囲まず、Mermaidのコードだけを書き込む

## 記述例

記述例と`references/rules.md`が食い違う場合は、`references/rules.md`を優先する。

- Markdownに埋め込む場合: [example-markdownWithMermaid.md](assets/examples/example-markdownWithMermaid.md)
- フローチャートの`.mmd`: [example-flowchart.mmd](assets/examples/example-flowchart.mmd)
- シーケンス図の`.mmd`: [example-sequenceDiagram.mmd](assets/examples/example-sequenceDiagram.mmd)

## 禁止事項

- 指示なしに画像へエクスポートしない
- 依頼内容や参照元から読み取れない処理や登場人物を、推測で図に加えない
