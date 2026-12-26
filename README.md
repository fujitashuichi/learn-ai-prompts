# README

## セットアップ

```sh
git clone https://github.com/fujitashuichi/learn-ai-prompts.git

task setup
```

## .agents/skills へのシンボリックリンク

共用SKILLをシンボリックリンクで参照する方式を採用します。

各LLMの`skills`ディレクトリから`.agents/skills`にリンクします。

```sh
# bash
ln -s "../.agents/skills" ".codex/skills"

# PowerShell
New-Item -ItemType SymbolicLink -Path .\.codex\skills -Target .\.agents\skills\
```

個別リンクの運用に変えるなど、リンクを削除したい場合は単にファイルを削除します。

```sh
rm .codex/skills
```

### Claude Code

Claude Code のみ、`skills/`に他のものが混ざる可能性があるので、各SKILLを個別にリンクします。

```sh
ln -s "../../.agents/skills/[skill-name]" .claude/skills/[skill-name]
```
