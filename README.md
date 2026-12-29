# README

## セットアップ

```sh
git clone https://github.com/fujitashuichi/learn-ai-prompts.git

task setup
```

> 下記のsymlinkを兼ねています

## .agents/skills へのシンボリックリンク

共用SKILLをシンボリックリンクで参照する方式を採用します。

各AIの`skills/<skill-name>`から`.agents/skills/<skill-name>`にリンクします。

```sh
task ai:symlink:claude
task ai:symlink:codex
...
task ai:symlink:all
```

> symlinkの自動化は思案中です。
>
> shを使っており、少なくとも Git Bash で動作していますが、OS差異が残っていると考えられます。

## Local LLM

`ollama`・`Open WebUI`・`Open Terminal`を立ち上げます。

```sh
task local-llm:up
```

> [!NOTE]
> `Open WebUI`のWindowsデスクトップ版を試しましたが、ローカルファイルアクセスの設定でUnixライクな環境との差異が出ました。
> Docker版にすることで差異をなくしています。
>
> `Open Terminal`については、スクリプト実行やファイル操作を伴う動作に必要であるという調べの元採用しています。

- `.env`ファイルで適した設定に変更します。
- 主にコンテキスト長とVRAM周辺を調整するために環境変数にしています
