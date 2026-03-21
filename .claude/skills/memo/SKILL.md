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
