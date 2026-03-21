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
