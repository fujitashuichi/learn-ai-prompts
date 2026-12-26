# このリポジトリの依存関係をmermaid化するプロンプト

```markdown
現在のリポジトリのSKILLを使ってみて、構築できているか確認できますでしょうか。
構築できている場合、Mermaidでリポジトリ内の依存関係を表現してみてください。
```

> [!NOTE]
> コミット`ae30197`時点の設計

## AI出力

### SKILL

```mermaid
flowchart LR

Claude[".claude/skills"]
Codex[".codex/skills"]
Missing[".skills/markdown/SKILL.md<br>(存在しない)"]

subgraph Agents[".agents/skills"]
    Markdown["markdown/SKILL.md"]

    subgraph MermaidSkill["mermaid"]
        Mermaid["SKILL.md"]
        Rules["references/rules.md"]
        Examples["assets/ の記述例3件"]
    end

    subgraph CreatorSkill["skill-creator"]
        Creator["SKILL.md"]
        CreatorRules["references/rules-markdown.md<br>(どこからも参照なし)"]
    end
end

Claude -.->|"リンクの想定だが実体コピー"| Agents
Codex -.->|"リンクの想定だが実体コピー"| Agents
Mermaid -->|"構文ルール"| Rules
Mermaid -->|"記述例"| Examples
Creator -.->|"参照切れ"| Missing
```

### ollama環境

```mermaid
flowchart LR

Readme["README.md"] -->|"task setup"| Taskfile["Taskfile.yaml"]
Taskfile -->|"ollama:up / ollama:down"| Compose["ollama/compose.yaml"]
Taskfile -->|"ollama:exec"| Container["ollamaコンテナ"]
Compose -->|"起動"| Container
Compose -->|"使用"| Image["ollama/ollama:latest"]
EnvExample["ollama/.env.example"] -.->|"変数名が1件不一致"| Compose
```
