# Phase 5: CLAUDE.md の更新

---

## 5-A: プロジェクト CLAUDE.md（`/独立戦略用/CLAUDE.md`）

以下のセクションを追加する:

```markdown
## 作業原則（このプロジェクト固有）

### エージェントの使い方
- エージェントは `.claude/agents/` に配置済み。Claude Code が自動認識する。
- 手動で指定する場合: 「x-post-agent を使って」のように名前で呼び出す
- スラッシュコマンドも利用可能: `/post`, `/memo`, `/weekly`

### Notion MCP の使用制限
- 1セッションあたりの Notion MCP 呼び出しは最小限に（目安: 合計20kトークン以内）
- 課題DB一括登録は1セッションで最大5件まで。超える場合は /clear してから継続
- notion-update-data-source を使う際は必ずステップ①→②→③を完了させる（ステップ③は失敗時も必須）

### コンテキスト管理
- トークンが60kを超えたら /clear + /catchup でリセット
- 長い作業の前に /dev-docs で plan/context/tasks ファイルを作成する
```

エージェント一覧テーブルを以下に差し替える（既存テーブルを削除して置換）:

```markdown
## エージェント一覧
以下のエージェントが `.claude/agents/` に配置されています。
自動起動のほか、名前またはスラッシュコマンドで呼び出せます。

| エージェント名 | トリガー例 | スラッシュコマンド |
|---|---|---|
| x-post-agent | 「投稿を作って」「Xのネタ」 | `/post` |
| memo-to-db-agent | 「メモをDBに」「課題を記録」 | `/memo` |
| cs-proposal-agent | 「提案文を作って」「この案件に応募」 | - |
| issue-analyst-agent | 「課題を分析して」「ツール化候補」 | - |
| portfolio-writer-agent | 「ポートフォリオを書いて」「営業資料」 | - |
| x-data-analyzer-agent | 「XのCSVを分析」「投稿効果を確認」 | - |
| dx-news-agent | 「今週のDXニュース」「ニュースから投稿ネタ」 | - |
```

---

## 5-B: グローバル CLAUDE.md（`~/.claude/CLAUDE.md`）

以下のセクションを追加する:

```markdown
## CLAUDE.md 管理ルール
- CLAUDE.md は合計 2,000 トークン（約 200 行）以内に収める
- /compact は使わない（不透明・エラーが起きやすいため）
- サブディレクトリの CLAUDE.md は 50〜100 行以内

## MCP 使用ガイドライン
- 1セッションで MCP が 20k トークンを超えたら /clear を検討する
- MCP は「セキュアなゲートウェイ」として最小限のツール数に抑える
- 多数の REST API を反映した設計は避ける（コンテキスト膨張のリスク）
```

---

## 完了チェック
- [ ] `/独立戦略用/CLAUDE.md` に作業原則・MCP制限を追記
- [ ] `/独立戦略用/CLAUDE.md` のエージェント一覧テーブルを更新
- [ ] `~/.claude/CLAUDE.md` に CLAUDE.md 管理ルール・MCP ガイドラインを追記
