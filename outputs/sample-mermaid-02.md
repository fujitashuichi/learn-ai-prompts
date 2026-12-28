# ollamaで試した例

> [!NOTE]
> 課題として、LLMの癖で装飾やCSS適用等が施される点が見受けられる。
> また、表示が崩れやすいHTMLタグなどを利用することがある。

```mermaid
flowchart TD
    %% デザインルール（簡潔に、見出し重視）
    direction TB

    subgraph Layer1 ["📦 スキル層"]
        direction LR
        SC["skill-creator<br><b>スキル作成器</b><br>SKILL 生成と管理"]:::main
        M["markdown<br><b>Markdown 構文ガイド</b><br>出力フォーマット定義"]:::main
        MRG["mermaid<br><b>図式生成</b><br>フローチャート・シーケンス図"]:::main

        style SC fill:#667eea,stroke:#333,stroke-width:2px,color:white
        style M fill:#5fa8ff,stroke:#333,stroke-width:1px
        style MRG fill:#ffb6c4,stroke:#333,stroke-width:1px
    end

    subgraph Layer2 ["📁 配置層"]
        direction LR
        SC_PATH[".agents/skills/skill-creator/"]:::path
        M_PATH[".agents/skills/markdown/"]:::path
        MRG_PATH[".agents/skills/mermaid/"]:::path

        style SC_PATH fill:#e8f4fd,stroke:#333,stroke-width:1px,stroke-dasharray:4 2
        style M_PATH fill:#e0f2ff,stroke:#333,stroke-width:1px,stroke-dasharray:4 2
        style MRG_PATH fill:#ffebe6,stroke:#333,stroke-width:1px,stroke-dasharray:4 2
    end

    %% 依存関係線
    SC -- "参照してスキル作成" --> M_PATH
    SC -- "参照して構造定義" --> MRG_PATH
```

---

> [!NOTE]
> 読み取り連鎖を4層までに制限したが、必要な情報をとれない可能性がある。
> 階層の深い探索をどう扱うか考える必要がある。

```mermaid
sequenceDiagram
    %% シナリオ：新しいスキルを自動生成
    participant User as ユーザー<br><small>「Python テスト作成スキルを作って」と依頼</small>
    participant SC as skill-creator<br><small>SKILL 作成器</small>
    participant MRG as mermaid<br><small>図式生成機能</small>
    participant M as markdown<br><small>構文ガイド</small>

    User->>SC: 1.要件ヒアリング（入力/出力形式など）
    SC->>M: 2.markdown/SKILL.md を読み込み<br><small>出力ルールを確認</small>

    par 並行処理：要件確定
        M-->>SC: Markdown 階層制限参照（4 段まで）
        MRG-->>SC: Mermaid 図式例を提供<br><small>要件定義の視覚化</small>
    end

    SC->>SC: 3.SKILL.md を作成<br><small>.agents/skills/ python-testcase/</small>

    User-->>SC: 4.検証要求<br><small>実際のテストを生成して確認</small>

    SC->>M: 5.Markdown にて手順出力
    SC->>MRG: 6.Mermaid でフロー図を描画
    SC-->>User: 完成！SKILL.md が生成されました

    User-->>User: ✅ スキルが有効になっているか確認
```
