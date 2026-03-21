# Phase 4: スラッシュコマンドの追加（skills で実装）

## 概要
`.claude/commands/` は使わず、`.claude/skills/` に統合して実装する。
スキルは `/スキル名` でスラッシュコマンドとして呼び出せるため、機能は同等。
`argument-hint` / `allowed-tools` などのフィールドも使えるため拡張性が高い。

---

## 作成するスキル

### `.claude/skills/post/SKILL.md`

```markdown
---
name: post
description: "X投稿アシスタントを起動して投稿案を作成する"
argument-hint: "[テーマや内容（省略可）]"
allowed-tools: Read
context: fork
---

x-post-agent を使って、以下を実行してください:

$ARGUMENTS が空の場合: 今週の月曜・水曜・金曜の投稿ネタを3件提案する
$ARGUMENTS がある場合: その内容をもとに投稿案を3パターン生成する

必ず docs/01_positioning.md と docs/02_x_strategy.md を参照してから出力する。
```

---

### `.claude/skills/memo/SKILL.md`

```markdown
---
name: memo
description: "メモを製造業課題DBに変換してNotionに登録する"
argument-hint: "[課題メモ]"
allowed-tools: Read, mcp__notion__notion-create-pages, mcp__notion__notion-update-data-source, mcp__notion__notion-fetch
context: fork
---

memo-to-db-agent を使って、以下を実行してください:

入力: $ARGUMENTS（課題メモ）

1. メモを課題DB形式（12列）に変換して確認用フォーマットで出力する
2. ユーザーに「Notionに直接登録しますか？」と確認する
3. 承認されたら3ステップ手順でNotionに登録する

必ず docs/04_issue_db_guide.md を参照してから変換する。
```

---

### `.claude/skills/weekly/SKILL.md`

```markdown
---
name: weekly
description: "週次レビュー: 今週の投稿スケジュールと課題DB登録状況を確認する"
allowed-tools: Read, WebSearch, WebFetch
context: fork
---

以下の週次レビューを実行してください:

## 1. 今週の投稿計画
x-post-agent を使って、今週の3投稿（月・水・金）の候補を提案する。
docs/02_x_strategy.md の3本柱（現場課題50%・知見共有30%・ストーリー20%）を参照すること。

## 2. 課題DB登録確認
今週登録できる課題メモがあるか確認し、あれば memo-to-db-agent で変換する。

## 3. ニュースチェック（水曜の場合）
今日が水曜日なら dx-news-agent で今週のDXニュースを取得する。
```

---

## commands/ との違い

| 項目 | `.claude/commands/` | `.claude/skills/` |
|---|---|---|
| スラッシュコマンド | ✅ `/post` で呼び出し可 | ✅ `/post` で呼び出し可 |
| `argument-hint` | ❌ 非対応 | ✅ オートコンプリートヒント |
| `allowed-tools` | ❌ 非対応 | ✅ ツール制限可 |
| `context: fork` | ❌ 非対応 | ✅ 独立コンテキストで実行 |
| 推奨度（公式） | 旧仕様 | 推奨 |

---

## 完了チェック
- [ ] `.claude/skills/post/SKILL.md` 作成
- [ ] `.claude/skills/memo/SKILL.md` 作成
- [ ] `.claude/skills/weekly/SKILL.md` 作成
