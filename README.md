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
task symlink:claude
task symlink:codex

task symlink:all
```
