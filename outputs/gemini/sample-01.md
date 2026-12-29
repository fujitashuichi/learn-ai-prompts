# Antigravity拡張機能を使った試行

```markdown
このリポジトリの設計について、Mermaidを使ってMarkdownにまとめてください。
依存図とシーケンス図を用いてください。
```

---

```text
Analyzed SKILL.md:L1-46
Analyzed SKILL.md:L1-56
Ran list repository files
Analyzed rules.md:L1-30
Analyzed example-markdownWithMermaid.md:L1-32
Analyzed README.md:L1-45
Analyzed AGENTS.md:L1-21
Analyzed Taskfile.yaml:L1-34
Analyzed compose.yaml:L1-33
Analyzed Taskfile.yaml:L1-22
Analyzed symlink-skills.sh:L1-31
Analyzed compose.yaml:L1-36
Analyzed README.md:L1-7
Analyzed README.md:L1-3
Analyzed .env.example:L1
Ran list top-level items
Analyzed .env.example:L1-11
Analyzed SKILL.md:L1-60
Analyzed SKILL.md:L1-15
Ran check symlink targets
```

このリポジトリ（`learn-ai-prompts`）の設計を、構成要素の**依存図**と主要フローの**シーケンス図**に分けてまとめます。

## 設計の概要

このリポジトリは、次の2つの柱で構成されています。

1. 共有スキルの管理と配布
   - `.agents/skills/` をスキルの単一の情報源（実体）として管理し、`scripts/symlink-skills.sh` によって `.claude/skills/`・`.codex/skills/`・`.gemini/skills/` へ相対シンボリックリンクを張ります。
   - パス表記ルールは `AGENTS.md` で定義され、相対リンクは各LLMディレクトリ内または `.agents/` 内に閉じる制約があります。
2. ローカルLLM実行環境
   - `compose.yaml`（`ollama/compose.yaml` を include）で `ollama`・`open-webui`・`open-terminal` の3コンテナを起動します。
   - Windows環境でのローカルファイルアクセスの差異をなくすため、Docker構成を採用しています。

## 依存図

タスクランナー（Taskfile）、スキル配布スクリプト、各LLMディレクトリ、およびDocker構成の依存関係です。

```mermaid
flowchart LR
    subgraph TaskRunner["タスク定義"]
        TaskRoot["Taskfile.yaml"]
        TaskScripts["scripts/Taskfile.yaml"]
        SymlinkSh["scripts/symlink-skills.sh"]
    end

    subgraph Skills["スキル管理"]
        AgentsSkills[".agents/skills/"]
        ClaudeSkills[".claude/skills/"]
        CodexSkills[".codex/skills/"]
        GeminiSkills[".gemini/skills/"]
    end

    subgraph LocalLLM["ローカルLLM構成"]
        EnvFiles[".env / ollama/.env"]
        ComposeRoot["compose.yaml"]
        ComposeOllama["ollama/compose.yaml"]
        Ollama["ollama<br>(port: 11434)"]
        OpenWebUI["open-webui<br>(port: 3000:8080)"]
        OpenTerminal["open-terminal<br>(port: 8000:8000)"]
    end

    TaskRoot -->|includes| TaskScripts
    TaskScripts -->|実行| SymlinkSh
    SymlinkSh -->|走査・リンク作成| ClaudeSkills
    SymlinkSh -->|走査・リンク作成| CodexSkills
    SymlinkSh -->|走査・リンク作成| GeminiSkills

    ClaudeSkills -.->|symlink| AgentsSkills
    CodexSkills -.->|symlink| AgentsSkills
    GeminiSkills -.->|symlink| AgentsSkills

    TaskRoot -->|up / down| ComposeRoot
    ComposeRoot -->|include| ComposeOllama
    EnvFiles -->|環境変数| ComposeRoot
    EnvFiles -->|環境変数| ComposeOllama
    ComposeOllama -->|定義| Ollama
    ComposeRoot -->|定義| OpenWebUI
    ComposeRoot -->|定義| OpenTerminal

    OpenWebUI -->|depends_on| Ollama
    OpenTerminal -->|マウント| AgentsSkills
```

補足として、スキル内の参照関係は以下のとおりです。

- `skill-creator` は `.agents/skills/markdown/SKILL.md` を参照してスキルを作成・更新します。
- `mermaid` は自身のディレクトリ内の `./references/rules.md` と `./assets/example-*.{md,mmd}` を参照します。

## シーケンス図

### 1. 初期セットアップとスキル配布

`task setup` を実行したときの処理フローです。Gitのシンボリックリンク設定を有効化したうえで、3つのLLMディレクトリに対してリンク切れの削除と相対シンボリックリンクの作成を行います。

```mermaid
sequenceDiagram
    participant Dev as 開発者
    participant RootTask as Taskfile.yaml
    participant Git as Git設定
    participant AiTask as scripts/Taskfile.yaml
    participant Script as symlink-skills.sh
    participant SrcDir as .agents/skills
    participant TargetDir as 各LLMのskillsディレクトリ

    Dev->>RootTask: task setup
    RootTask->>Git: git config core.symlinks true
    RootTask->>AiTask: task ai:symlink:all

    loop claude / codex / gemini
        AiTask->>Script: sh symlink-skills.sh ../.agents/skills ../<llm>/skills
        Script->>TargetDir: リンク切れのシンボリックリンクを削除
        Script->>SrcDir: 実体ディレクトリを走査
        Script->>TargetDir: 相対シンボリックリンクを作成(ln -sfn)
    end

    AiTask-->>RootTask: 配布完了
    RootTask-->>Dev: セットアップ完了
```

### 2. ローカルLLM環境の起動

`task local-llm:up` を実行したときの処理フローです。`ollama` 単体起動の残りがあれば先に停止し、`compose.yaml` から3つのコンテナを起動します。

```mermaid
sequenceDiagram
    participant Dev as 開発者
    participant RootTask as Taskfile.yaml
    participant Compose as Docker Compose
    participant Ollama as ollamaコンテナ
    participant WebUI as open-webuiコンテナ
    participant Term as open-terminalコンテナ

    Dev->>RootTask: task local-llm:up
    RootTask->>Compose: docker compose -f ./ollama/compose.yaml down
    RootTask->>Compose: docker compose -f ./compose.yaml up -d
    Compose->>Ollama: 起動(11434 / GPU・ヘルスチェック)
    Compose->>WebUI: 起動(3000:8080 / depends_on: ollama)
    Compose->>Term: 起動(8000:8000 / .agentsをマウント)
    WebUI->>Ollama: API接続(http://ollama:11434)
    RootTask-->>Dev: OpenWebUI:http://localhost:3000
```

## 補足事項

- `outputs/` はスキルを使って生成した出力サンプルを配置するディレクトリです。
- `workspace/.agents` は現状、空のディレクトリとして配置されています。
- ファイルとして保存したい場合は、保存先パスを指定してください。
