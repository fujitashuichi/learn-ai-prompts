# 標準の記述例

原則、指示がなければ`mermaid`ブロックで記述する。

## flowchart

```mermaid
flowchart TD

StartAnything[開始] --> IsTrue[条件分岐]

CallFuncA[処理A] 
CallFuncB[処理B]

IsTrue -->|True| CallFuncA
IsTrue -->|False| CallFuncB

CallFuncA & CallFuncB --> End[終了]
```

## sequenceDiagram

```mermaid
sequenceDiagram
    participant Alice as アリス
    participant John as ジョン

    Alice->>+John: Hello John, how are you?
    Alice->>+John: John, can you hear me?
    John-->>-Alice: Hi Alice, I can hear you!
    John-->>-Alice: I feel great!
```
