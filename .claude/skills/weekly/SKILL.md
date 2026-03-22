---
name: weekly
description: "週次レビュー: 今週の投稿スケジュールと課題DB登録状況を確認する"
allowed-tools: Read, WebSearch, WebFetch, mcp__notion__notion-create-pages, mcp__notion__notion-update-data-source, mcp__notion__notion-fetch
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
